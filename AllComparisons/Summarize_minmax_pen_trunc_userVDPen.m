clc
clear
load("OTO_minmax_pen/OTO_minmax_pen_userOptimized.mat")
data=[all_rho'];
load("TTO_minmax_pen/TTO_minmax_pen_userOptimized.mat")
data=[data,all_rho'];
%load("TTO_RP_minmax_pen/TTO_RP_minmax_pen.mat")
%data=[data,all_rho'];
load("TTO_9M_minmax_pen/TTO_9M_minmax_pen_userOptimized.mat")
data=[data,all_rho'];
figure(2)
clf
hold on
% patches=violin([all_rho_1to1',all_rho_2to1'],'xlabel',{'1-1 matching','2-1 matching'});
% minVal=min(patches(1,1).Vertices(:,2))

% daviolinplot([all_rho_1to1',all_rho_2to1'],'violin','full','box',0,'outliers',0)

vplot=violinplot([data],{'OOM','DVM','VM'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
vplot(1,1).MeanPlot.LineWidth=5;
vplot(1,2).MeanPlot.LineWidth=5;
vplot(1,3).MeanPlot.LineWidth=5;
%vplot(1,4).MeanPlot.LineWidth=5;

% scatter([1],[min(vplot(1,1).ScatterPlot.YData)])

% annotation('textarrow',[0.2,0.2],[0.1,0.12],'String',strcat('Minimum: ',num2str(min(vplot(1,1).ScatterPlot.YData),3)));

t=text(1,min(vplot(1,1).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,1).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(1,max(vplot(1,1).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,1).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(min(vplot(1,1).ViolinPlot.Vertices(:,1)),vplot(1,1).MedianPlot.YData,'\rightarrow');
width=t.Extent(1,3);
delete(t)
t=text(min(vplot(1,1).ViolinPlot.Vertices(:,1))-width,vplot(1,1).MedianPlot.YData,'\rightarrow');
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(min(vplot(1,1).ViolinPlot.Vertices(:,1))-width*4.1,vplot(1,1).MedianPlot.YData+0.6,strcat('Median: ',num2str(vplot(1,1).MedianPlot.YData,3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')

t=text(max(vplot(1,1).ViolinPlot.Vertices(:,1)),vplot(1,1).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,1).MeanPlot.YData(1,1),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')

t=text(2,min(vplot(1,2).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,2).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(2,max(vplot(1,2).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,2).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(min(vplot(1,2).ViolinPlot.Vertices(:,1)),vplot(1,2).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,2).MedianPlot.YData,3),'\rightarrow '));
width=t.Extent(1,3);
delete(t)
t=text(min(vplot(1,2).ViolinPlot.Vertices(:,1))-width,vplot(1,2).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,2).MedianPlot.YData,3),'\rightarrow '));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(max(vplot(1,2).ViolinPlot.Vertices(:,1)),vplot(1,2).MeanPlot.YData(1,1),'\leftarrow');
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(max(vplot(1,2).ViolinPlot.Vertices(:,1)),vplot(1,2).MeanPlot.YData(1,1)+0.6,strcat('Mean: ',num2str(vplot(1,2).MeanPlot.YData(1,1),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')


t=text(3,min(vplot(1,3).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,3).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(3,max(vplot(1,3).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,3).ScatterPlot.YData),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(min(vplot(1,3).ViolinPlot.Vertices(:,1)),vplot(1,3).MedianPlot.YData,'\rightarrow ');
width=t.Extent(1,3);
delete(t)
t=text(min(vplot(1,3).ViolinPlot.Vertices(:,1))-width,vplot(1,3).MedianPlot.YData,'\rightarrow ');
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')
t=text(min(vplot(1,3).ViolinPlot.Vertices(:,1))-width-0.2,vplot(1,3).MedianPlot.YData-0.6,strcat('Median: ',num2str(vplot(1,3).MedianPlot.YData,3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')

t=text(max(vplot(1,3).ViolinPlot.Vertices(:,1)),vplot(1,3).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,3).MeanPlot.YData(1,1),3)));
set(t,'FontSize',12)
set(t,'FontWeight','bold')
set(t,'FontName','times')

% t=text(4,min(vplot(1,4).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,4).ScatterPlot.YData),4)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(4,max(vplot(1,4).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,4).ScatterPlot.YData),4)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(min(vplot(1,4).ViolinPlot.Vertices(:,1)),vplot(1,3).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,4).MedianPlot.YData,4),'\rightarrow '));
% width=t.Extent(1,3);
% delete(t)
% t=text(min(vplot(1,4).ViolinPlot.Vertices(:,1))-width,vplot(1,4).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,4).MedianPlot.YData,4),'\rightarrow '));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(max(vplot(1,4).ViolinPlot.Vertices(:,1)),vplot(1,4).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,4).MeanPlot.YData(1,1),4)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')

ylabel('Penalty value')
title('1000 random experiments')
ax = gca;
ax.YGrid = 'on';
set(gca,'FontSize',12)
set(gca,'FontWeight','bold')
set(gca,'FontName','times')

% load("compared_2_1_CH_tucson.mat")
% data=[max(all_rho_1to1,[],2),max(all_rho_2to1,[],2)];
% load("compared_2_1_CH_tucson_recalc.mat")
% data=[data,max(all_rho_2to1,[],2)];
% figure(2)
% clf
% hold on
% X=categorical({'1-1 matching','2-1 matching','2-1 matching updated penalties'});
% b = bar(X,data);
% for i=1:size(b,2)
%     xtips = b(i).XEndPoints;
%     ytips = b(i).YEndPoints;
%     labels = string(b(i).YData);
%     t=text(xtips,ytips,labels,'HorizontalAlignment','center',...
%         'VerticalAlignment','bottom');
%     set(t,'FontSize',12)
%     set(t,'FontWeight','bold')
%     set(t,'FontName','times')
% end
% ylabel("Penalty (rho)")
% title("Tucson experiment")
% ax = gca;
% ax.YGrid = 'on';
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')
% ylim([1,3.5])
% % set(gca, 'TickLabelInterpreter', 'latex')

exportgraphics(gcf,'randomExp_3MatchingTypesV4_userVDPen.pdf','ContentType','vector')