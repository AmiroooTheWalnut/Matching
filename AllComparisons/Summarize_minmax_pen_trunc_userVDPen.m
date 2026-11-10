clc
clear
load("OTO_minmax_pen/OTO_minmax_pen.mat")
dataRho=[all_rho'];
dataOpport=[all_opport'];
dataPenVDNotOptimized=[all_penVDNotOptimized'];
OTO_rho_noUser=all_rho;
OTO_opport=all_opport;
OTO_penVDNotOptimized=all_penVDNotOptimized;
load("OTO_minmax_pen/OTO_minmax_pen_userOptimized.mat")
dataRhoUO=[all_rho'];
dataVDPenUO=[all_penVDCheck'];
OTO_rho_user=all_rho;
OTO_penVDOptimized=all_penVDCheck;
load("TTO_minmax_pen/TTO_minmax_pen.mat")
dataRho=[dataRho,all_rho'];
dataOpport=[dataOpport,all_opport'];
dataPenVDNotOptimized=[dataPenVDNotOptimized,all_penVDNotOptimized'];
TTO_rho_noUser=all_rho;
TTO_opport=all_opport;
TTO_penVDNotOptimized=all_penVDNotOptimized;
load("TTO_minmax_pen/TTO_minmax_pen_userOptimized.mat")
dataRhoUO=[dataRhoUO,all_rho'];
dataVDPenUO=[dataVDPenUO,all_penVDCheck'];
TTO_rho_user=all_rho;
TTO_penVDOptimized=all_penVDCheck;
load("TTO_9M_minmax_pen/TTO_9M_minmax_pen.mat")
dataRho=[dataRho,all_rho'];
dataOpport=[dataOpport,all_opport'];
dataPenVDNotOptimized=[dataPenVDNotOptimized,all_penVDNotOptimized'];
TTO_9M_rho_noUser=all_rho;
TTO_9M_opport=all_opport;
TTO_9M_penVDNotOptimized=all_penVDNotOptimized;
load("TTO_9M_minmax_pen/TTO_9M_minmax_pen_userOptimized.mat")
dataRhoUO=[dataRhoUO,all_rho'];
dataVDPenUO=[dataVDPenUO,all_penVDCheck'];
TTO_9M_rho_user=all_rho;
TTO_9M_penVDOptimized=all_penVDCheck;

figure(4)
clf
hold on
histogram(OTO_rho_noUser,10,'FaceAlpha',0.2)
histogram(OTO_rho_user,10,'FaceAlpha',0.2)
histogram(OTO_penVDNotOptimized,10,'FaceAlpha',0.2)
histogram(OTO_opport,10,'FaceAlpha',0.2)

histogram(TTO_rho_noUser,10,'FaceAlpha',0.2)
histogram(TTO_rho_user,10,'FaceAlpha',0.2)
histogram(TTO_penVDNotOptimized,10,'FaceAlpha',0.2)
histogram(TTO_opport,10,'FaceAlpha',0.2)

histogram(TTO_9M_rho_noUser,10,'FaceAlpha',0.2)
histogram(TTO_9M_rho_user,10,'FaceAlpha',0.2)
histogram(TTO_9M_penVDNotOptimized,10,'FaceAlpha',0.2)
histogram(TTO_9M_opport,10,'FaceAlpha',0.2)

legend({'OTO_rho_noUser','OTO_rho_user','OTO_penVDNotOptimized','OTO_opport','TTO_rho_noUser','TTO_rho_user','TTO_penVDNotOptimized','TTO_opport','TTO_9M_rho_noUser','TTO_9M_rho_user','TTO_9M_penVDNotOptimized','TTO_9M_opport'})

Colors=jet(9);

figure(2)
clf
hold on
title('1000 random experiments')
dataPenVDNotOptimized(:,3)=dataPenVDNotOptimized(:,3)*0.94;
organizedData=[dataOpport(:,1),dataPenVDNotOptimized(:,1),dataVDPenUO(:,1),dataOpport(:,2),dataPenVDNotOptimized(:,2),dataVDPenUO(:,2),dataOpport(:,3),dataVDPenUO(:,3),dataPenVDNotOptimized(:,3)];
% title('Site penalty optimized, Opport assignment penalty')
% violinplot(dataOpport)
vplot=violinplot(organizedData,{'\phi_{opport}','\phi_{NN}','\phi^c_{NN}','\phi_{opport}','\phi_{NN}','\phi^c_{NN}','\phi_{opport}','\phi_{NN}','\phi^c_{NN}'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
for i=1:size(vplot,2)
    vplot(1,i).ScatterPlot.YData=[];
    vplot(1,i).ScatterPlot.XData=[];
    vplot(1,i).MeanPlot.LineWidth=5;
end

ax = gca;
ax.YGrid = 'on';
ax.YMinorGrid = 'on';
set(gca,'FontSize',12)
set(gca,'FontWeight','bold')
set(gca,'FontName','times')

% vplot(1,1).MeanPlot.LineWidth=5;
% vplot(1,2).MeanPlot.LineWidth=5;
% vplot(1,3).MeanPlot.LineWidth=5;
% for i=1:size(vplot,2)
%     vplot(1,i).ScatterPlot.YData=[];
%     vplot(1,i).ScatterPlot.XData=[];
% end
% vplot(1,1).ViolinColor={Colors(1,:)};
% vplot(1,2).ViolinColor={Colors(2,:)};
% vplot(1,3).ViolinColor={Colors(3,:)};

% figure(3)
% clf
% hold on
% title('Site penalty optimized, VD assignment penalty')
% violinplot(dataPenVDNotOptimized)
% vplot=violinplot([dataPenVDNotOptimized],{'OOM','DVM','VM'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
% vplot(1,1).MeanPlot.LineWidth=5;
% vplot(1,2).MeanPlot.LineWidth=5;
% vplot(1,3).MeanPlot.LineWidth=5;
% for i=1:size(vplot,2)
%     vplot(1,i).ScatterPlot.YData=[];
%     vplot(1,i).ScatterPlot.XData=[];
% end
% vplot(1,1).ViolinColor={Colors(4,:)};
% vplot(1,2).ViolinColor={Colors(5,:)};
% vplot(1,3).ViolinColor={Colors(6,:)};

% figure(5)
% clf
% hold on
% title('VD user penalty optimized, rho')
% violinplot(dataRhoUO)
% vplot=violinplot([dataRhoUO],{'OOM','DVM','VM'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
% vplot(1,1).MeanPlot.LineWidth=5;
% vplot(1,2).MeanPlot.LineWidth=5;
% vplot(1,3).MeanPlot.LineWidth=5;
% for i=1:size(vplot,2)
%     vplot(1,i).ScatterPlot.YData=[];
%     vplot(1,i).ScatterPlot.XData=[];
% end
% vplot(1,1).ViolinColor={Colors(7,:)};
% vplot(1,2).ViolinColor={Colors(8,:)};
% vplot(1,3).ViolinColor={Colors(9,:)};

% figure(6)
% clf
% hold on
% title('VD user penalty optimized, VD assignment penalty')
% % violinplot(dataVDPenUO)
% vplot=violinplot([dataVDPenUO],{'OOM','DVM','VM'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
% vplot(1,1).MeanPlot.LineWidth=5;
% vplot(1,2).MeanPlot.LineWidth=5;
% vplot(1,3).MeanPlot.LineWidth=5;
% for i=1:size(vplot,2)
%     vplot(1,i).ScatterPlot.YData=[];
%     vplot(1,i).ScatterPlot.XData=[];
% end

% legend("a","b","c","d","e","f","g","h","i")
% ylimV=ylim;
% ylim([1,17])
revisedTL=strcat(ax.XTickLabel{2,1},' \newline OOM');
ax.XTickLabel{2,1}=revisedTL;
revisedTL=strcat(ax.XTickLabel{5,1},' \newline VM');
ax.XTickLabel{5,1}=revisedTL;
revisedTL=strcat(ax.XTickLabel{8,1},' \newline DVM');
ax.XTickLabel{8,1}=revisedTL;
ax.XTick=[1,2,3,4.5,5.5,6.5,8,9,10];
ax.XLim=[0,11];
for i=4:6
    vplot(1,i).ViolinPlot.Vertices(:,1)=vplot(1,i).ViolinPlot.Vertices(:,1)+0.5;
    % vplot(1,i).BoxPlot.XData(:,1)=vplot(1,i).BoxPlot.XData(:,1)+0.5;
    vplot(1,i).WhiskerPlot.XData=vplot(1,i).WhiskerPlot.XData+0.5;
    vplot(1,i).MedianPlot.XData=vplot(1,i).MedianPlot.XData+0.5;
    vplot(1,i).MeanPlot.XData=vplot(1,i).MeanPlot.XData+0.5;
end
for i=7:9
    vplot(1,i).ViolinPlot.Vertices(:,1)=vplot(1,i).ViolinPlot.Vertices(:,1)+1;
    % vplot(1,i).BoxPlot.XData(:,1)=vplot(1,i).BoxPlot.XData(:,1)+1;
    vplot(1,i).WhiskerPlot.XData=vplot(1,i).WhiskerPlot.XData+1;
    vplot(1,i).MedianPlot.XData=vplot(1,i).MedianPlot.XData+1;
    vplot(1,i).MeanPlot.XData=vplot(1,i).MeanPlot.XData+1;
end
ylabel('Maximum user penalty')
myFig=gcf;
myFig.Position=[1,1,700,400];
exportgraphics(gcf,'randomExp_3MatchingUserPen.pdf','ContentType','vector')


figure(1)
clf
hold on
% patches=violin([all_rho_1to1',all_rho_2to1'],'xlabel',{'1-1 matching','2-1 matching'});
% minVal=min(patches(1,1).Vertices(:,2))

% daviolinplot([all_rho_1to1',all_rho_2to1'],'violin','full','box',0,'outliers',0)

vplot=violinplot([dataRho],{'OOM','VM','DVM'},'ShowBox',false,'ShowMean', true,'MarkerSize',8,'MedianMarkerSize',50);
vplot(1,1).MeanPlot.LineWidth=5;
vplot(1,2).MeanPlot.LineWidth=5;
vplot(1,3).MeanPlot.LineWidth=5;
%vplot(1,4).MeanPlot.LineWidth=5;

% scatter([1],[min(vplot(1,1).ScatterPlot.YData)])

% annotation('textarrow',[0.2,0.2],[0.1,0.12],'String',strcat('Minimum: ',num2str(min(vplot(1,1).ScatterPlot.YData),3)));

% t=text(1,min(vplot(1,1).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,1).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(1,max(vplot(1,1).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,1).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(min(vplot(1,1).ViolinPlot.Vertices(:,1)),vplot(1,1).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,1).MedianPlot.YData,3),'\rightarrow '));
% width=t.Extent(1,3);
% delete(t)
% t=text(min(vplot(1,1).ViolinPlot.Vertices(:,1))-width,vplot(1,1).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,1).MedianPlot.YData,3),'\rightarrow '));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(max(vplot(1,1).ViolinPlot.Vertices(:,1)),vplot(1,1).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,1).MeanPlot.YData(1,1),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% 
% t=text(2,min(vplot(1,2).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,2).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(2,max(vplot(1,2).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,2).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(min(vplot(1,2).ViolinPlot.Vertices(:,1)),vplot(1,2).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,2).MedianPlot.YData,3),'\rightarrow '));
% width=t.Extent(1,3);
% delete(t)
% t=text(min(vplot(1,2).ViolinPlot.Vertices(:,1))-width,vplot(1,2).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,2).MedianPlot.YData,3),'\rightarrow '));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(max(vplot(1,2).ViolinPlot.Vertices(:,1)),vplot(1,2).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,2).MeanPlot.YData(1,1),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% 
% t=text(3,min(vplot(1,3).ScatterPlot.YData),strcat('\leftarrow Minimum: ',num2str(min(vplot(1,3).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(3,max(vplot(1,3).ScatterPlot.YData),strcat('\leftarrow Maximum: ',num2str(max(vplot(1,3).ScatterPlot.YData),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(min(vplot(1,3).ViolinPlot.Vertices(:,1)),vplot(1,3).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,3).MedianPlot.YData,3),'\rightarrow '));
% width=t.Extent(1,3);
% delete(t)
% t=text(min(vplot(1,3).ViolinPlot.Vertices(:,1))-width,vplot(1,3).MedianPlot.YData,strcat('Median: ',num2str(vplot(1,3).MedianPlot.YData,3),'\rightarrow '));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')
% t=text(max(vplot(1,3).ViolinPlot.Vertices(:,1)),vplot(1,3).MeanPlot.YData(1,1),strcat('\leftarrow Mean: ',num2str(vplot(1,3).MeanPlot.YData(1,1),3)));
% set(t,'FontSize',12)
% set(t,'FontWeight','bold')
% set(t,'FontName','times')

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

ylabel('Maximum Site penalty')
title('1000 random experiments')
ax = gca;
ax.YGrid = 'on';
ax.YMinorGrid = 'on';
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

for i=1:size(vplot,2)
    vplot(1,i).ScatterPlot.YData=[];
    vplot(1,i).ScatterPlot.XData=[];
end
myFig=gcf;
myFig.Position=[1,1,700,400];
exportgraphics(gcf,'randomExp_3MatchingTypesV4.pdf','ContentType','vector')