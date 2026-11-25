clc
clear

figure1=figure(1);
clf
hold on
daspect([1,1,1])
rng(23)%12 17
n=3;
np=3;
x=rand(1,n);
y=rand(1,n);
xp=rand(1,np);
yp=rand(1,np);
rho=2;
% for i=1:n
%     nearestIndex=-1;
%     minDist=10000;
%     for ip=1:np
%         % if i~=ip
%             distV=sqrt((x(1,i)-xp(1,ip))^2+(y(1,i)-yp(1,ip))^2);
%             if distV<minDist
%                 minDist=distV;
%                 nearestIndex=ip;
%             end
%         % end
%     end
%     r=minDist;
%     x0=x(1,i);
%     y0=y(1,i);
%     theta = linspace(0, 2*pi, 100);
%     xx = x0 + r * cos(theta);
%     yy = y0 + r * sin(theta);
% 
%     plot(xx, yy, '-b', 'LineWidth', 2, 'LineStyle','--');
% 
%     r=minDist*rho;
%     theta = linspace(0, 2*pi, 100);
%     xx = x0 + r * cos(theta);
%     yy = y0 + r * sin(theta);
% 
%     plot(xx, yy, '-b', 'LineWidth', 2, 'LineStyle','-');
%     origDir=cd('AllComparisons/TTO_9M_minmax_pen/');
%     myDrawArrow(x(1,i),xp(1,nearestIndex),y(1,i),yp(1,nearestIndex),[0,0,1],0.08,2,0.3)
%     % quiver(x0, y0, xp(1,nearestIndex)-x0, yp(1,nearestIndex)-y0, 'off', 'b');
%     % axis equal; 
%     % annotation('arrow', [x0, xp(1,nearestIndex)], [y0, yp(1,nearestIndex)]);
%     cd(origDir)
%     disp('!')
% end
for i=1:np
    nearestIndex=-1;
    minDist=10000;
    for ip=1:n
        % if i~=ip
            distV=sqrt((xp(1,i)-x(1,ip))^2+(yp(1,i)-y(1,ip))^2);
            if distV<minDist
                minDist=distV;
                nearestIndex=ip;
            end
        % end
    end
    r=minDist;
    x0=xp(1,i);
    y0=yp(1,i);
    theta = linspace(0, 2*pi, 100);
    xx = x0 + r * cos(theta);
    yy = y0 + r * sin(theta);
    if i==1
        hC=plot(xx, yy, '-r', 'LineWidth', 2, 'LineStyle','--');
    else
        plot(xx, yy, '-r', 'LineWidth', 2, 'LineStyle','--');
    end

    r=minDist*rho;
    theta = linspace(0, 2*pi, 100);
    xx = x0 + r * cos(theta);
    yy = y0 + r * sin(theta);

    if i==1
        hCD=plot(xx, yy, '-r', 'LineWidth', 2, 'LineStyle','-');
    else
        plot(xx, yy, '-r', 'LineWidth', 2, 'LineStyle','-');
    end
    % myDrawArrow(xp(1,i),x(1,nearestIndex),yp(1,i),y(1,nearestIndex),[1,0,0],0.08,2,0.3)
    % h=quiver(x0, y0, x(1,nearestIndex)-x0, y(1,nearestIndex)-y0, 'off', 'r')
    % h.MaxHeadSize=0.5;
    for ip=1:n
        distV=sqrt((xp(1,i)-x(1,ip))^2+(yp(1,i)-y(1,ip))^2);
        if distV<minDist*rho
            % line([x0,x(1,ip)],[y0,y(1,ip)],'LineStyle','--')
            myDrawArrow(xp(1,i),x(1,ip),yp(1,i),y(1,ip),[1,0,0],0.08,2,0.3)
        end
    end
    disp('!')
end
hS=scatter(x,y,80,[0,0,1],'filled');
hG=scatter(xp,yp,80,[1,0,0],'filled');
% axis off
set(gca, 'XTickLabel', [], 'YTickLabel', []);
legend([hS,hG,hC,hCD],'Shops','Gyms','Nearest shop (D)','\rho*D, \rho=2','Location','southeast')
set(gca,'FontName','Times New Roman');

exportgraphics(gcf, 'g_hat_p.pdf','ContentType','vector')