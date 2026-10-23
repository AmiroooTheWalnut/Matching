clc
clear

Ax=0;
Ay=0;

Bx=[-2,2,-1.5,1.5,-1.5,1.5];
By=[0,0,2,2,-2,-2];

figure(1)
clf
hold on

lowPen=1.6;
highPen=8;
step=0.8;

cmap = jet(size(lowPen:step:highPen,2));
counter=1;
% for rho=lowPen:step:highPen
rho=2.0;

    centers=zeros(2,size(Bx,2));
    radiuses=zeros(1,size(Bx,2));
    for i=1:size(Bx,2)
        % centerSelf=[Bx(1,i),By(1,i)];
        centerSelf=[Ax,Ay];
        centerVector=[-Bx(1,i)+Ax,-By(1,i)+Ay];
        centers(:,i)=(centerSelf-(1/((rho-1)*(rho+1)))*centerVector)';
        radiuses(1,i)=sqrt((centerVector(1,1)^2)+(centerVector(1,2)^2))*(rho/((rho-1)*(rho+1)));
    end

    %scatter(centers(1,:),centers(2,:))
    %size(Bx,2)

    for i=size(Bx,2):-1:1
        % scatter(centers(1,i),centers(2,i))
        theta=0:0.1:2*pi;
        x = centers(1,i) + radiuses(1,i)*cos(theta);
        y = centers(2,i) + radiuses(1,i)*sin(theta);
        P = polyshape(x,y);
        color=[0.8,0.8,0.8];
        plot(P,'FaceColor',cmap(counter,:),'FaceAlpha',0.25,'EdgeAlpha',0)
    end
    counter=counter+1;
% end
h=voronoi([Bx,Ax],[By,Ay]);
set(h, 'Color', 'r')
% scatter(Ax,Ay,120,[1,0,0],'pentagram','filled')
scatter(Bx,By,[],[0,1,0],'filled')
% colormap(cmap);
% cb=colorbar;
% temp1=lowPen:step:highPen;
% set(gca, 'clim', [lowPen highPen]);
% set(cb, 'ticks', 1:size(temp1,2), 'ticklabels', cellstr(num2str(temp1')));
daspect([1,1,1])
set(gca,'FontName','Times New Roman');

exportgraphics(gcf, 'forbiddenRegionsCore.pdf','ContentType','vector')