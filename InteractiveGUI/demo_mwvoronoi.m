%DEMO_MWVORONOI  Examples of the multiplicatively weighted Voronoi diagram.
%   Runs mwvoronoi on random sites and shows four views:
%     1. the weighted diagram, with each site's weight written next to it
%     2. the same diagram over a colour map of the nearest site, computed
%        point by point, as a visual check of the edges
%     3. equal weights: mwvoronoi drawn over MATLAB's own voronoi
%     4. the [vx,vy,E] outputs, with arcs and straight edges in different
%        colours

clear; close all;
rng(4);                         % repeatable example

n = 15;
x = rand(n,1);
y = rand(n,1);
w = 1 + 2*rand(n,1);            % weights between 1 and 3

% myFig=figure(1);
% mwvoronoi(gca, x, y, w);


figure('Name', 'Multiplicatively weighted Voronoi diagram', ...
       'Position', [100 100 1100 900]);

% 1. Weighted diagram ------------------------------------------------------
subplot(2,2,1);
mwvoronoi(x, y, w);
axis equal; xlim([-0.1 1.1]); ylim([-0.1 1.1]);
text(x + 0.015, y + 0.015, compose('%.2f', w), 'FontSize', 8);
title('mwvoronoi(x, y, w)');

% 2. Check against a brute-force nearest-site map -------------------------
subplot(2,2,2);
[gx, gy] = meshgrid(linspace(-0.1, 1.1, 600));
D = hypot(gx(:) - x.', gy(:) - y.') ./ w.';    % weighted distance to each site
[~, owner] = min(D, [], 2);
imagesc([-0.1 1.1], [-0.1 1.1], reshape(owner, size(gx)));
set(gca, 'YDir', 'normal');
colormap(gca, lines(n));
hold on;
mwvoronoi(x, y, w, 'k-', 'LineWidth', 1.2);
hold off;
axis equal; xlim([-0.1 1.1]); ylim([-0.1 1.1]);
title('Edges over the nearest-site map');

% 3. Equal weights give the ordinary Voronoi diagram ----------------------
subplot(2,2,3);
hv = voronoi(x, y);
set(hv(2), 'LineWidth', 3, 'Color', [0.7 0.85 1]);
hold on;
h = mwvoronoi(x, y, ones(n,1), 'r--', 'LineWidth', 1.2);
hold off;
axis equal; xlim([-0.1 1.1]); ylim([-0.1 1.1]);
legend([hv(2) h(2)], {'voronoi', 'mwvoronoi, w = 1'}, 'Location', 'southoutside');
title('Equal weights: same as voronoi(x, y)');

% 4. Outputs: [vx, vy] segments and the exact edge list E -----------------
subplot(2,2,4);
[vx, vy, E] = mwvoronoi(x, y, w);
isArc = strcmp({E.Type}, 'arc');
hold on;
for k = find(isArc)
    plot(E(k).X, E(k).Y, '-', 'Color', [0.85 0.33 0.10]);
end
for k = find(~isArc)
    plot(E(k).X, E(k).Y, '-', 'Color', [0 0.45 0.74], 'LineWidth', 1.5);
end
plot(x, y, 'k.', 'MarkerSize', 12);
hold off; box on;
axis equal; xlim([-0.1 1.1]); ylim([-0.1 1.1]);
title(sprintf('%d edges (%d arcs), %d segments in vx/vy', ...
      numel(E), nnz(isArc), size(vx,2)));

fprintf('Edges: %d (%d circular arcs, %d straight)\n', numel(E), nnz(isArc), nnz(~isArc));
fprintf('[vx, vy] hold %d segments, same format as [vx, vy] = voronoi(x, y)\n', size(vx,2));
