clc
clear

figure1=figure(1);
middleSize=0.5;

x=[0,1+middleSize];
y=[0,0];
xp=[1,2+middleSize];
yp=[0,0];

n=size(x,2);
np=size(xp,2);

origDir=cd("AllComparisons/OTO_minmax_pen/");
[sol,rho_1to1,objVal_1to1]=Model_OTO_minmax_pen(n,np,x,y,xp,yp,0.001,0,[]);
cd(origDir);
[X,Y] = meshgrid(-0.5:0.02:3,-1:0.009:1);
origDir=cd("AllComparisons/");
[pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp);
cd(origDir);


% text(1,0.2,strcat('\rho=',num2str(1/middleSize)),'Color',[1,0,0],'FontName','Times New Roman')
% text(1+middleSize,0.2,strcat('\rho=',num2str(1/middleSize)),'Color',[1,0,0],'FontName','Times New Roman')
% 
% text(0,0.2,strcat('\rho=',num2str(1)),'Color',[1,0,0],'FontName','Times New Roman')
% text(2+middleSize,0.2,strcat('\rho=',num2str(1)),'Color',[1,0,0],'FontName','Times New Roman')
% 
% text(1+middleSize/2-0.1,0,strcat('\rho=',num2str(num2str((1/middleSize)*2+1))),'Color',[1,0,0],'FontName','Times New Roman')


% Create text
text('Parent',gca,'FontSize',12,'FontName','Times New Roman',...
    'String',strcat('\rho=',num2str(1/middleSize)),...
    'Position',[0.87013 0.16004 -2.8421709430404e-14],...
    'Color',[1 0 0]);

% Create text
text('Parent',gca,'FontSize',12,'FontName','Times New Roman',...
    'String',strcat('\rho=',num2str(1/middleSize)),...
    'Position',[1.41009 0.17003 -2.8421709430404e-14],...
    'Color',[1 0 0]);

% Create text
text('Parent',gca,'FontSize',12,'FontName','Times New Roman',...
    'String',strcat('\rho=',num2str(1)),...
    'Position',[-0.10989 0.18002 -2.8421709430404e-14],...
    'Color',[1 0 0]);

% Create text
text('Parent',gca,'FontSize',12,'FontName','Times New Roman',...
    'String',strcat('\rho=',num2str(1)),...
    'Position',[2.38012 0.18002 -2.8421709430404e-14],...
    'Color',[1 0 0]);

% Create text
text('Parent',gca,'FontSize',12,'FontName','Times New Roman',...
    'String',strcat('\rho=',num2str(num2str((1/middleSize)*2+1))),...
    'Position',[1.12003 0.43956 -4.2632564145606e-14],...
    'Color',[1 0 0]);

% Create arrow
annotation(gcf,'arrow',[0.4599375 0.459714285714285],...
    [0.597505490141108 0.520325203252032]);

colormap("parula")

colorbar

set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

exportgraphics(gcf,'TightBoundPenalty.pdf','ContentType','vector')