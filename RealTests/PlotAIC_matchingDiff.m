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
set(f1,'outerposition',[0 0 0.15 0.38])
clf
hold on
plot(t_nm*0.01,'LineWidth',3)
plot(t_m*0.01,'LineWidth',3)
plot(t_9*0.01,'LineWidth',3)
plot(t_V*0.01,'LineWidth',3)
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
legend1=legend({'Unrestricted','OOM','DVM','VM'},"Location","best");
set(legend1,...
    'Position',[0.600602546302144 0.664140565337165 0.154491015180142 0.230407517158126]);
% set(legend1,...
%     'Position',[0.559019436682492 0.676679732506178 0.227915190239256 0.230407517158126]);

exportgraphics(gcf,'tucson_m_nm.pdf','ContentType','vector')
saveas(f1,'tucson_m_nm.png')


f1=figure(2);
set(f1,'units','normalized')
set(f1,'outerposition',[0 0 0.15 0.38])
clf
hold on
plot(t_nm_184,'LineWidth',3)
plot(t_m_184,'LineWidth',3)
plot(t_9_184,'LineWidth',3)
plot(t_V_184,'LineWidth',3)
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
legend({'Unrestricted','OOM','DVM','VM'},"Location","best")

exportgraphics(gcf,'tucson184_m_nm.pdf','ContentType','vector')
saveas(f1,'tucson184_m_nm.png')




s_nm=readmatrix("seattle_noMatching.csv");
s_m=readmatrix("seattle_matching.csv");
s_9=readmatrix("seattle_9_matching.csv");
s_V=readmatrix("seattle_Vmatching.csv");
s_nm_262=readmatrix("seattle262_noMatching.csv");
s_m_262=readmatrix("seattle262_matching.csv");
s_9_262=readmatrix("seattle262_9_matching.csv");
s_V_262=readmatrix("seattle262_Vmatching.csv");


f1=figure(3);
set(f1,'units','normalized')
set(f1,'outerposition',[0 0 0.15 0.38])
clf
hold on
plot(s_nm,'LineWidth',3)
plot(s_m,'LineWidth',3)
plot(s_9,'LineWidth',3)
plot(s_V,'LineWidth',3)
%set(findall(gcf,'-property','FontSize'),'FontSize',11)
set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

ax = gca;
ax.YGrid = 'on';
ax.FontSize = 12; 
%ax.FontName = 'times';
ax.FontWeight = 'bold';

ylabel('Infection to population ratio')
xlabel('Days after 1 March 2021')
title('Simulation of AIC for Seattle')
legend({'Unrestricted','OOM','DVM','VM'},"Location","best")

exportgraphics(gcf,'seattle_m_nm.pdf','ContentType','vector')
saveas(f1,'seattle_m_nm.png')


f1=figure(4);
set(f1,'units','normalized')
set(f1,'outerposition',[0 0 0.15 0.38])
clf
hold on
plot(s_nm_262,'LineWidth',3)
plot(s_m_262,'LineWidth',3)
plot(s_9_262,'LineWidth',3)
plot(s_V_262,'LineWidth',3)
%set(findall(gcf,'-property','FontSize'),'FontSize',11)
set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

ax = gca;
ax.YGrid = 'on';
ax.FontSize = 12; 
%ax.FontName = 'times';
ax.FontWeight = 'bold';

ylabel('Infection to population ratio')
xlabel('Days after 1 March 2021')
title('Simulation of AIC for Seattle')
legend({'Unrestricted','OOM','DVM','VM'},"Location","best")

exportgraphics(gcf,'seattle262_m_nm.pdf','ContentType','vector')
saveas(f1,'seattle262_m_nm.png')