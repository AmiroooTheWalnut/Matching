clc
clear

t_nm=readmatrix("tucson_noMatching.csv");
t_m=readmatrix("tucson_matching.csv");
t_9=readmatrix("tucson_9_matching.csv");
t_V=readmatrix("tucson_Vmatching.csv");
t_nm_184=readmatrix("tucson184_noMatching.csv");
t_m_184=readmatrix("tucson184_matching.csv");
t_9_184=readmatrix("tucson184_9_matching.csv");
t_V_184=readmatrix("tucson184_Vmatching.csv");


f1=figure(1);
set(f1,'units','normalized')
set(f1,'outerposition',[0 0 0.3 0.38])
clf
hold on
plot(t_nm*0.01,'LineWidth',3)
plot(t_m*0.01,'LineWidth',3)
% plot(t_9*0.01,'LineWidth',3)
% plot(t_V*0.01,'LineWidth',3)
%set(findall(gcf,'-property','FontSize'),'FontSize',11)
set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

ax = gca;
ax.YGrid = 'on';
ax.FontSize = 12; 
%ax.FontName = 'times';
ax.FontWeight = 'bold';

ylabel('Infection to population ratio')
xlabel('Days after 1 March 2021')
title('Simulation of AIC for Tucson')
legend1=legend({'Unrestricted','Matched locations'},"Location","best");
set(legend1,...
    'Position',[0.559019436682492 0.676679732506178 0.227915190239256 0.230407517158126]);

exportgraphics(gcf,'tucson_m_nm_SIMPLE.pdf','ContentType','vector')
saveas(f1,'tucson_m_nm_SIMPLE.png')