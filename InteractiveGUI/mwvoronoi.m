function varargout = mwvoronoi(varargin)
%MWVORONOI Multiplicatively weighted Voronoi diagram.
%   MWVORONOI(X,Y,W) plots the multiplicatively weighted Voronoi diagram of
%   the sites (X(i),Y(i)) with positive weights W(i). The region of site i
%   is the set of points P for which
%
%       |P - S_i| / W(i)  <=  |P - S_j| / W(j)    for every j,
%
%   so a larger weight gives a larger region. The boundary between two
%   sites with different weights is an arc of a circle (an Apollonius
%   circle); between two sites with equal weights it is a straight line.
%   With all weights equal the result is the ordinary diagram drawn by
%   VORONOI(X,Y).
%
%   MWVORONOI(X,Y,W,LineSpec) draws the edges with the given line spec,
%   for example MWVORONOI(X,Y,W,'r-').
%
%   MWVORONOI(AX,...) plots into the axes AX instead of the current axes.
%
%   MWVORONOI(...,Name,Value) accepts these options:
%     'BoundingBox'  [xmin xmax ymin ymax]: edges are clipped to this box.
%                    Default: the data range enlarged by one data span on
%                    every side, so unbounded edges run past the view.
%     'Resolution'   Samples per box diagonal used to turn arcs into line
%                    segments. Default 2000.
%   Any other Name,Value pairs are passed to PLOT for the edges.
%
%   H = MWVORONOI(...) returns graphics handles: H(1) the sites, H(2) the
%   edges.
%
%   [VX,VY] = MWVORONOI(...) returns the edges without plotting, as 2-by-M
%   matrices of line-segment end points in the same format as VORONOI, so
%   PLOT(VX,VY,'-',X,Y,'.') draws the diagram. Arcs are returned as chains
%   of short segments.
%
%   [VX,VY,E] = MWVORONOI(...) also returns a struct array E with one
%   element per edge and the exact geometry:
%     Sites     [i j], the two sites the edge separates
%     Type      'arc' or 'line'
%     Center    arc: circle center;      line: a point on the line
%     Radius    arc: circle radius;      line: []
%     Direction arc: [];                 line: unit direction vector
%     Range     arc: [theta0 theta1] (radians, theta1 > theta0)
%               line: [t0 t1], so the edge is Center + t*Direction
%     X, Y      sampled polyline of the edge
%
%   Example:
%       x = rand(12,1); y = rand(12,1); w = 1 + 2*rand(12,1);
%       mwvoronoi(x,y,w); axis equal
%
%   See also VORONOI, VORONOIN, DELAUNAY.

[ax, x, y, w, lineSpec, bbox, res, plotArgs] = parseInputs(varargin{:});

E = computeEdges(x, y, w, bbox, res);

if nargout >= 2
    [vx, vy] = edgesToSegments(E);
    out = {vx, vy, E};
    varargout = out(1:nargout);
    return
end

% ---------------------------------------------------------------- plotting
if isempty(ax)
    ax = newplot;
else
    ax = newplot(ax);
end
replacing = strcmp(ax.NextPlot, 'replace') || strcmp(ax.NextPlot, 'replacechildren');

[ex, ey] = edgesToNaNPolyline(E);
if isempty(lineSpec)
    lineSpec = '-';
end
hE = plot(ax, ex, ey, lineSpec, plotArgs{:});
oldNext = ax.NextPlot;
ax.NextPlot = 'add';
hS = plot(ax, x, y, '.', 'Color', hE.Color, 'MarkerSize', 12);
ax.NextPlot = oldNext;

if replacing && ~isempty(x)
    % Same view as VORONOI: the data range plus a 10% margin.
    xr = [min(x) max(x)];  yr = [min(y) max(y)];
    dx = 0.1 * diff(xr);   dy = 0.1 * diff(yr);
    if dx == 0, dx = max(0.1*abs(xr(1)), 1); end
    if dy == 0, dy = max(0.1*abs(yr(1)), 1); end
    set(ax, 'XLim', xr + [-dx dx], 'YLim', yr + [-dy dy]);
end

if nargout == 1
    varargout{1} = [hS; hE];
end
end

% =========================================================================
function [ax, x, y, w, lineSpec, bbox, res, plotArgs] = parseInputs(varargin)
args = varargin;
ax = [];
if ~isempty(args) && isscalar(args{1}) && isgraphics(args{1}, 'axes')
    ax = args{1};
    args(1) = [];
end
if numel(args) < 3
    error('mwvoronoi:notEnoughInputs', 'Inputs X, Y and W are required.');
end
x = args{1}; y = args{2}; w = args{3};
args(1:3) = [];

validateattributes(x, {'numeric'}, {'real', 'finite'}, 'mwvoronoi', 'X');
validateattributes(y, {'numeric'}, {'real', 'finite'}, 'mwvoronoi', 'Y');
validateattributes(w, {'numeric'}, {'real', 'finite', 'positive'}, 'mwvoronoi', 'W');
x = double(x(:)); y = double(y(:)); w = double(w(:));
if numel(y) ~= numel(x)
    error('mwvoronoi:sizeMismatch', 'X and Y must have the same number of elements.');
end
if isscalar(w)
    w = repmat(w, size(x));
elseif numel(w) ~= numel(x)
    error('mwvoronoi:sizeMismatch', 'W must be a scalar or have one weight per site.');
end
if size(unique([x y], 'rows'), 1) < numel(x)
    error('mwvoronoi:duplicateSites', 'The sites must be distinct points.');
end

lineSpec = '';
if mod(numel(args), 2) == 1
    if ~(ischar(args{1}) || isstring(args{1}))
        error('mwvoronoi:badInput', 'Expected a LineSpec or Name,Value pairs.');
    end
    lineSpec = char(args{1});
    args(1) = [];
end

bbox = [];
res = 2000;
plotArgs = {};
for k = 1:2:numel(args)
    name = args{k};
    if ~(ischar(name) || isstring(name))
        error('mwvoronoi:badInput', 'Option names must be text.');
    end
    switch lower(char(name))
        case 'boundingbox'
            bbox = double(args{k+1}(:)');
            if numel(bbox) ~= 4 || any(~isfinite(bbox)) || bbox(2) <= bbox(1) || bbox(4) <= bbox(3)
                error('mwvoronoi:badBox', 'BoundingBox must be [xmin xmax ymin ymax].');
            end
        case 'resolution'
            res = double(args{k+1});
            validateattributes(res, {'numeric'}, {'scalar', 'positive', 'finite'}, 'mwvoronoi', 'Resolution');
        otherwise
            plotArgs(end+1:end+2) = args(k:k+1); %#ok<AGROW>
    end
end

if isempty(bbox) && ~isempty(x)
    span = max([max(x)-min(x), max(y)-min(y)]);
    if span == 0
        span = max(1, max(abs([x; y])));
    end
    bbox = [min(x)-span, max(x)+span, min(y)-span, max(y)+span];
end
end

% =========================================================================
function E = computeEdges(x, y, w, bbox, res)
% For every pair (i,j) take the bisector curve, cut it where it crosses the
% bisectors (i,k) of all other sites k and the box sides, and keep the
% pieces on which sites i and j are both nearest in the weighted sense.
E = struct('Sites', {}, 'Type', {}, 'Center', {}, 'Radius', {}, ...
           'Direction', {}, 'Range', {}, 'X', {}, 'Y', {});
n = numel(x);
if n < 2
    return
end
S = [x y];
diagLen = hypot(bbox(2)-bbox(1), bbox(4)-bbox(3));
step = diagLen / res;
boxTol = 1e-9 * diagLen;

for i = 1:n-1
    others0 = [1:i-1, i+1:n];
    for j = i+1:n
        others = others0(others0 ~= j);
        isLine = sameWeight(w(i), w(j));
        if isLine
            p0 = (S(i,:) + S(j,:)) / 2;
            d = S(j,:) - S(i,:);
            d = [-d(2) d(1)] / norm(d);
            [t0, t1] = clipLine(p0, d, bbox);
            if isempty(t0), continue, end
            bp = [t0 t1];
            for k = others
                [A, B, C] = bisectorCoeffs(S(i,:), S(k,:), w(i), w(k));
                r = roots([A, 2*A*(p0*d') + B*d', A*(p0*p0') + B*p0' + C]);
                r = real(r(abs(imag(r)) <= 1e-12 * max(1, abs(real(r)))));
                bp = [bp, r(r > t0 & r < t1).']; %#ok<AGROW>
            end
            curve = @(t) p0 + t(:) * d;
        else
            wi2 = w(i)^2; wj2 = w(j)^2;
            c = (wj2*S(i,:) - wi2*S(j,:)) / (wj2 - wi2);
            rad = w(i)*w(j)*norm(S(i,:) - S(j,:)) / abs(wj2 - wi2);
            bp = [0, 2*pi];
            for k = others
                [A, B, C] = bisectorCoeffs(S(i,:), S(k,:), w(i), w(k));
                a = 2*A*rad*c + rad*B;
                rhs = -(A*(c*c' + rad^2) + B*c' + C);
                bp = [bp, cosSinRoots(a(1), a(2), rhs)]; %#ok<AGROW>
            end
            % Box sides: x = xmin, x = xmax, y = ymin, y = ymax.
            bp = [bp, cosSinRoots(rad, 0, bbox(1) - c(1)), ...
                      cosSinRoots(rad, 0, bbox(2) - c(1)), ...
                      cosSinRoots(0, rad, bbox(3) - c(2)), ...
                      cosSinRoots(0, rad, bbox(4) - c(2))]; %#ok<AGROW>
            curve = @(t) c + rad * [cos(t(:)) sin(t(:))];
        end

        bp = sort(bp);
        bp = bp([true, diff(bp) > 1e-12 * max(1, abs(bp(end)))]);
        if numel(bp) < 2, continue, end

        % Test the middle of every piece.
        tm = (bp(1:end-1) + bp(2:end)) / 2;
        P = curve(tm);
        ok = pieceValid(P, S, w, i, others, bbox, boxTol);

        % Merge neighbouring valid pieces into edges.
        runs = validRuns(ok);
        if isempty(runs), continue, end
        ranges = [bp(runs(:,1)).', bp(runs(:,2)+1).'];
        if ~isLine && size(ranges,1) > 1 && ok(1) && ok(end)
            % The circle wraps around: join the last piece with the first.
            ranges(1,:) = [ranges(end,1), ranges(1,2) + 2*pi];
            ranges(end,:) = [];
        end

        for r = 1:size(ranges,1)
            t0 = ranges(r,1); t1 = ranges(r,2);
            if isLine
                P = curve([t0 t1]);  % a straight edge needs only its end points
                e = struct('Sites', [i j], 'Type', 'line', 'Center', p0, ...
                           'Radius', [], 'Direction', d, 'Range', [t0 t1], ...
                           'X', P(:,1), 'Y', P(:,2));
            else
                m = max(ceil(rad*(t1 - t0) / step), ceil((t1 - t0) / (2*pi) * 256));
                m = min(max(m, 8), 20000) + 1;
                P = curve(linspace(t0, t1, m));
                e = struct('Sites', [i j], 'Type', 'arc', 'Center', c, ...
                           'Radius', rad, 'Direction', [], 'Range', [t0 t1], ...
                           'X', P(:,1), 'Y', P(:,2));
            end
            E(end+1) = e; %#ok<AGROW>
        end
    end
end
end

% -------------------------------------------------------------------------
function tf = sameWeight(a, b)
tf = abs(a - b) <= 1e-12 * max(a, b);
end

% -------------------------------------------------------------------------
function [A, B, C] = bisectorCoeffs(si, sk, wi, wk)
% Bisector of sites i and k as  A*|p|^2 + B*p' + C = 0, from
%   wk^2*|p - si|^2 - wi^2*|p - sk|^2 = 0.
% Negative values are on site i's side.
if sameWeight(wi, wk)
    wi = 1; wk = 1;
end
wi2 = wi^2; wk2 = wk^2;
A = wk2 - wi2;
B = -2 * (wk2*si - wi2*sk);
C = wk2*(si*si') - wi2*(sk*sk');
s = max([abs(A), norm(B), abs(C)]);
A = A/s; B = B/s; C = C/s;
end

% -------------------------------------------------------------------------
function th = cosSinRoots(a, b, d)
% Angles in [0, 2*pi) with a*cos(t) + b*sin(t) = d.
R = hypot(a, b);
if R == 0 || abs(d) > R
    th = zeros(1, 0);
    return
end
phi = atan2(b, a);
delta = acos(max(-1, min(1, d / R)));
th = mod(phi + [-delta, delta], 2*pi);
end

% -------------------------------------------------------------------------
function [t0, t1] = clipLine(p0, d, bbox)
% Parameter range of p0 + t*d inside the box (slab method).
t0 = -Inf; t1 = Inf;
lo = bbox([1 3]); hi = bbox([2 4]);
for a = 1:2
    if d(a) == 0
        if p0(a) < lo(a) || p0(a) > hi(a)
            t0 = []; t1 = []; return
        end
    else
        ta = sort([(lo(a) - p0(a)) / d(a), (hi(a) - p0(a)) / d(a)]);
        t0 = max(t0, ta(1)); t1 = min(t1, ta(2));
    end
end
if t1 <= t0
    t0 = []; t1 = [];
end
end

% -------------------------------------------------------------------------
function ok = pieceValid(P, S, w, i, others, bbox, boxTol)
inBox = P(:,1) >= bbox(1) - boxTol & P(:,1) <= bbox(2) + boxTol & ...
        P(:,2) >= bbox(3) - boxTol & P(:,2) <= bbox(4) + boxTol;
fi = hypot(P(:,1) - S(i,1), P(:,2) - S(i,2)) / w(i);
if isempty(others)
    ok = inBox.';
    return
end
fk = hypot(P(:,1) - S(others,1).', P(:,2) - S(others,2).') ./ w(others).';
ok = (inBox & all(fi <= fk * (1 + 1e-10), 2)).';
end

% -------------------------------------------------------------------------
function runs = validRuns(ok)
% [first last] indices of consecutive true entries.
d = diff([false, ok, false]);
runs = [find(d == 1).', find(d == -1).' - 1];
end

% -------------------------------------------------------------------------
function [vx, vy] = edgesToSegments(E)
vx = zeros(2, 0); vy = zeros(2, 0);
for k = 1:numel(E)
    X = E(k).X; Y = E(k).Y;
    vx = [vx, [X(1:end-1).'; X(2:end).']]; %#ok<AGROW>
    vy = [vy, [Y(1:end-1).'; Y(2:end).']]; %#ok<AGROW>
end
end

% -------------------------------------------------------------------------
function [ex, ey] = edgesToNaNPolyline(E)
if isempty(E)
    ex = NaN; ey = NaN;
    return
end
ex = cell(1, numel(E)); ey = ex;
for k = 1:numel(E)
    ex{k} = [E(k).X; NaN];
    ey{k} = [E(k).Y; NaN];
end
ex = vertcat(ex{:}); ey = vertcat(ey{:});
end
