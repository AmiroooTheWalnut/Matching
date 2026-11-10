clc
clear

Ax=0;
Ay=0;

Bx=[-2,2,-1.5,1.5,-1.5,1.5];
By=[0,0,2,2,-2,-2];

Cx=0.8;
Cy=0.8;

Dx=[-3.5	3.5	-3	3	-3	3];
Dy=[0	0	2.0	2.0	-2.0	-2.0];
sol=eye(7,7);

baseDir=cd("AllComparisons/OTO_minmax_pen");
[X,Y] = meshgrid(-4.0:0.008:4.0,-4.5:0.008:4.5);
[penVD,assignmentVD]=userPenaltyVDInternal(X,Y,sol,[Bx,Ax],[By,Ay],[Dx,Cx],[Dy,Cy]);
cd(baseDir)

figure(1)
clf
hold on
image(X(1,:),Y(:,1)',penVD,'CDataMapping','scaled')

hVS=voronoi([Bx,Ax],[By,Ay]);
set(hVS, 'Color',[1,0.6,0], 'LineWidth',6)

hVG=voronoi([Dx,Cx],[Dy,Cy]);
set(hVG, 'Color',[0,1.0,0], 'LineWidth',6)

hVp=voronoi([Bx,Ax,Dx,Cx],[By,Ay,Dy,Cy]);
set(hVp, 'Color',[1,0.0,0], 'LineWidth',2)

for i=1:size(Bx,2)
    line([Bx(1,i),Dx(1,i)],[By(1,i),Dy(1,i)],'Color',[0,0,0],'LineWidth',2,'HandleVisibility','off')
end
mH=line([Ax,Cx],[Ay,Cy],'Color',[0,0,0],'LineWidth',2);

%rho=6;
starShopH=scatter(Ax,Ay,200,'pentagram','filled','MarkerFaceColor',[1,0.6,0]);
sH=scatter(Bx,By,120,'filled','MarkerFaceColor',[1,0.6,0]);
scatter(Cx,Cy,120,'filled','MarkerFaceColor',[0,1,0],'HandleVisibility','off')
gH=scatter(Dx,Dy,120,'filled','MarkerFaceColor',[0,1,0]);

% lowPen=1.6;
% highPen=8;
% step=0.8;
% 
% cmap = jet(size(lowPen:step:highPen,2));
% counter=1;
% for rho=lowPen:step:highPen
% 
%     centers=zeros(2,size(Bx,2));
%     radiuses=zeros(1,size(Bx,2));
%     for i=1:size(Bx,2)
%         centerSelf=[Bx(1,i),By(1,i)];
%         centerVector=[-Bx(1,i)+Ax,-By(1,i)+-Ay];
%         centers(:,i)=(centerSelf-(1/((rho-1)*(rho+1)))*centerVector)';
%         radiuses(1,i)=sqrt((centerVector(1,1)^2)+(centerVector(1,2)^2))*(rho/((rho-1)*(rho+1)));
%     end
% 
%     %scatter(centers(1,:),centers(2,:))
%     %size(Bx,2)
% 
%     for i=size(Bx,2):-1:1
%         % scatter(centers(1,i),centers(2,i))
%         theta=0:0.1:2*pi;
%         x = centers(1,i) + radiuses(1,i)*cos(theta);
%         y = centers(2,i) + radiuses(1,i)*sin(theta);
%         P = polyshape(x,y);
%         color=[0.8,0.8,0.8];
%         plot(P,'FaceColor',cmap(counter,:),'FaceAlpha',0.25,'EdgeAlpha',0)
%     end
%     counter=counter+1;
% end
% colormap(cmap);
cb=colorbar;
% temp1=lowPen:step:highPen;
% set(gca, 'clim', [lowPen highPen]);
% set(cb, 'ticks', 1:size(temp1,2), 'ticklabels', cellstr(num2str(temp1')));
daspect([1,1,1])
set(gca,'FontName','Times New Roman');
xlim([-4.0,4.0]);
ylim([-4.5,4.5]);
legend([hVS(2,1),hVG(2,1),hVp(2,1),mH,starShopH,sH,gH],{'VD of shops','VD of gyms','VD of $S \cup G$','Matching','Star-shaped shop','Shops','Gyms'}, 'Interpreter', 'latex');
title("User penalty")
exportgraphics(gcf, 'userPenVDMaxPenProof.pdf','ContentType','vector')