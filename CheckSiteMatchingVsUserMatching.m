clc
clear

isCheckPermute=0;

Ax=[-4.1,-5.1,-7.76,-5.96,-3.15];
Ay=[0,0,0,-4.97,-2.62];

dx=-5.96+4.62;
dy=-4.97+3.85;
R=dy/dx;
dxR=0.0023197;
Bx=[2.19,3.72,-6.03,-6.02,-4.62-dxR];
By=[0.79,1.35,1.79,0,-3.85-dxR*R];

root=cd('AllComparisons/OTO_minmax_pen/');
[matching_sol,rho,objVal,w,w_s,w_g,d]=Model_OTO_minmax_pen(5,5,Ax,Ay,Bx,By,0,0,[]);
cd(root);

figure(1)
clf
hold on
scatter(Ax,Ay)
scatter(Bx,By)
ANames={'A_1','A_2','A_5','{A^p}_5','{A^p}_1'};
BNames={'B_1','{B^p}_1','B_2','B_5','{B^p}_5'};
for i=1:size(Ax,2)
    text(Ax(1,i),Ay(1,i),ANames{1,i})
    text(Bx(1,i),By(1,i),BNames{1,i})
end

root=cd('InteractiveGUI/');
sol1=[1	0	0	0	0
    0	0	1	0	0
    0	0	0	1	0
    0	0	0	0	1
    0	1	0	0	0];
% sol1=matching_sol;

for i=1:size(Ax,2)
    for j=1:size(Bx,2)
        if sol1(i,j)==1
            h=line([Ax(1,i),Bx(1,j)],[Ay(1,i),By(1,j)],'color','r','LineWidth',8,'LineStyle','-');
            h.Color = [h.Color 0.5];
        end
    end
end

xRange=[-8.1,4.1];
yRange=[-5.1,2.1];
[X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
[pen,assignment]=userPenaltyVD(X,Y,sol1,Ax,Ay,Bx,By);
cd(root)
h=image(xRange,yRange,pen,'CDataMapping','scaled');
uistack(h,'bottom')
fprintf('Max user penalty is %f\n', max(max(pen)))

ASitePenaltySol1(1,size(Ax,2))=0;
for i=1:size(Ax,2)
    miDist=inf;
    minDistIndex=-1;
    connectedIndex=-1;
    connectedDist=inf;
    for j=1:size(Bx,2)
        dist=pdist([Ax(1,i),Ay(1,i);Bx(1,j),By(1,j)]);
        if dist<miDist
            miDist=dist;
            minDistIndex=j;
        end
        if sol1(i,j)==1
            connectedIndex=j;
            connectedDist=dist;
        end
    end
    ASitePenaltySol1(1,i)=connectedDist/miDist;
end

BSitePenaltySol1(1,size(Ax,2))=0;
for i=1:size(Bx,2)
    miDist=inf;
    minDistIndex=-1;
    connectedIndex=-1;
    connectedDist=inf;
    for j=1:size(Ax,2)
        dist=pdist([Ax(1,i),Ay(1,i);Bx(1,j),By(1,j)]);
        if dist<miDist
            miDist=dist;
            minDistIndex=j;
        end
        if sol1(i,j)==1
            connectedIndex=j;
            connectedDist=dist;
        end
    end
    BSitePenaltySol1(1,i)=connectedDist/miDist;
end

for i=1:size(Ax,2)
    text(Ax(1,i),Ay(1,i)+0.1,num2str(ASitePenaltySol1(1,i)))
    text(Bx(1,i),By(1,i)+0.2,num2str(BSitePenaltySol1(1,i)))
end
fprintf('Max site penalty is %f\n', max(max(ASitePenaltySol1),max(BSitePenaltySol1)))

figure(2)
clf
hold on
scatter(Ax,Ay)
scatter(Bx,By)

root=cd('InteractiveGUI/');
sol2=[0	1	0	0	0
    0	0	1	0	0
    0	0	0	1	0
    0	0	0	0	1
    1	0	0	0	0];

for i=1:size(Ax,2)
    for j=1:size(Bx,2)
        if sol2(i,j)==1
            h=line([Ax(1,i),Bx(1,j)],[Ay(1,i),By(1,j)],'color','r','LineWidth',8,'LineStyle','-');
            h.Color = [h.Color 0.5];
        end
    end
end

xRange=[-8.1,4.1];
yRange=[-5.1,2.1];
[X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
[pen,assignment]=userPenaltyVD(X,Y,sol2,Ax,Ay,Bx,By);
cd(root)
h=image(xRange,yRange,pen,'CDataMapping','scaled');
uistack(h,'bottom')
fprintf('Max user penalty is %f\n', max(max(pen)))

ASitePenaltySol2(1,size(Ax,2))=0;
for i=1:size(Ax,2)
    miDist=inf;
    minDistIndex=-1;
    connectedIndex=-1;
    connectedDist=inf;
    for j=1:size(Bx,2)
        dist=pdist([Ax(1,i),Ay(1,i);Bx(1,j),By(1,j)]);
        if dist<miDist
            miDist=dist;
            minDistIndex=j;
        end
        if sol2(i,j)==1
            connectedIndex=j;
            connectedDist=dist;
        end
    end
    ASitePenaltySol2(1,i)=connectedDist/miDist;
end

BSitePenaltySol2(1,size(Ax,2))=0;
for i=1:size(Bx,2)
    miDist=inf;
    minDistIndex=-1;
    connectedIndex=-1;
    connectedDist=inf;
    for j=1:size(Ax,2)
        dist=pdist([Ax(1,i),Ay(1,i);Bx(1,j),By(1,j)]);
        if dist<miDist
            miDist=dist;
            minDistIndex=j;
        end
        if sol2(i,j)==1
            connectedIndex=j;
            connectedDist=dist;
        end
    end
    BSitePenaltySol2(1,i)=connectedDist/miDist;
end

for i=1:size(Ax,2)
    text(Ax(1,i),Ay(1,i)+0.1,num2str(ASitePenaltySol2(1,i)))
    text(Bx(1,i),By(1,i)+0.2,num2str(BSitePenaltySol2(1,i)))
end
fprintf('Max site penalty is %f\n', max(max(ASitePenaltySol2),max(BSitePenaltySol2)))

% return

if isCheckPermute==1

    P = perms(1:5);
    lowestUserPenalty=inf;
    lowestUserPenaltySol=[];
    root=cd('InteractiveGUI/');
    figure(3)
    clf
    hold on
    scatter(Ax,Ay)
    scatter(Bx,By)
    for p=1:size(P,1)
        solution=[];
        for m=1:size(Ax,2)
            solution(m,P(p,m))=1;
        end
        [X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
        [pen,assignment]=userPenaltyVD(X,Y,solution,Ax,Ay,Bx,By);
        maxPen=max(max(pen));
        if solution==sol2
            disp('DEBUGING!!!')
        end
        if maxPen<lowestUserPenalty
            lowestUserPenalty=maxPen;
            lowestUserPenaltySol=solution;
        end
        fprintf('Permutation percentage %f\n',p/size(P,1))
    end
    bestSol=lowestUserPenaltySol;

    for i=1:size(Ax,2)
        for j=1:size(Bx,2)
            if bestSol(i,j)==1
                h=line([Ax(1,i),Bx(1,j)],[Ay(1,i),By(1,j)],'color','r','LineWidth',8,'LineStyle','-');
                h.Color = [h.Color 0.5];
            end
        end
    end

    xRange=[-8.1,4.1];
    yRange=[-5.1,2.1];
    [X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
    [pen,assignment]=userPenaltyVD(X,Y,bestSol,Ax,Ay,Bx,By);
    cd(root)
    h=image(xRange,yRange,pen,'CDataMapping','scaled');
    uistack(h,'bottom')
    fprintf('Optimal user penalty is %f\n', lowestUserPenalty)
    lowestUserPenaltySol

end

root=cd('InteractiveGUI/');
f4=figure(4);
clf
hold on
% axis tight
% box off
%set(gca, 'LooseInset', get(gca, 'TightInset'));
% tiledlayout(1,1,"TileSpacing","none")
scatter(Ax,Ay,"filled")
scatter(Bx,By,"filled")
h=voronoi([Ax,Bx],[Ay,By]);
set(h, 'Color', 'black')

for i=1:size(Ax,2)
    for j=1:size(Bx,2)
        if sol1(i,j)==1
            h=line([Ax(1,i),Bx(1,j)],[Ay(1,i),By(1,j)],'color','r','LineWidth',4,'LineStyle','-');
            h.Color = [h.Color 0.4];
        end
    end
end

xRange=[-8.1,4.1];
yRange=[-5.1,2.1];
[X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
[pen,assignment]=userPenaltyVD(X,Y,sol1,Ax,Ay,Bx,By);
cd(root)
h=image(xRange,yRange,pen,'CDataMapping','scaled');
uistack(h,'bottom')
colorbar
% f4.set("Position",[680,177,914,697],'Units','pixels')
f4.set("Position",[680,177,720,450],'Units','pixels')
[~,I]=max(pen,[],'all');
maxPenY=floor(I/size(pen,1))+1;
maxPenX=mod(I,size(pen,1));
%text(X(maxPenX,maxPenY),Y(maxPenX,maxPenY),num2str(pen(maxPenX,maxPenY)));
%text(Ax(1,5),Ay(1,5),num2str(ASitePenaltySol1(1,5)));
%text(Bx(1,5),By(1,5),num2str(BSitePenaltySol1(1,5)));

hold(gca,'off');

% Create colorbar
colorbar(gca,'Position',...
    [0.86870897155361 0.190817790530846 0.0218818380743983 0.654232424677188],...
    'FontName','Times New Roman');

% Create arrow
annotation(f4,'arrow',[0.412472647702403 0.432749817651345],...
    [0.450502152080348 0.399094951268989]);

% Create textbox
annotation(f4,'textbox',...
    [0.352175009117431 0.451893176552543 0.161 0.084],...
    'String',{'Max site penalty:','4.1332'},...
    'FontName','Times New Roman',...
    'BackgroundColor',[0.901960784313726 0.901960784313726 0.901960784313726]);

% Create arrow
annotation(f4,'arrow',[0.434354485776803 0.390352616703134],...
    [0.332855093256816 0.336250185524168]);

% Create textbox
annotation(f4,'textbox',...
    [0.435001185266224 0.290745746680681 0.161 0.084],...
    'String',{'Max user penalty:','9.1491'},...
    'FontName','Times New Roman',...
    'BackgroundColor',[0.901960784313726 0.901960784313726 0.901960784313726]);

fig=gcf;
fig.Color=[1,1,1];

ax = gca;
xlim([-8.3,4.8])
ylim([-5.3,2.3])
% ax.XAxis.Visible = 'off';
% ax.YAxis.Visible = 'off';
exportgraphics(gcf, 'maxSiteUser1.pdf','ContentType','vector')
grid on


root=cd('InteractiveGUI/');
f5=figure(5);
clf
hold on
scatter(Ax,Ay,"filled")
scatter(Bx,By,"filled")
h=voronoi([Ax,Bx],[Ay,By]);
set(h, 'Color', 'black')


for i=1:size(Ax,2)
    for j=1:size(Bx,2)
        if sol2(i,j)==1
            h=line([Ax(1,i),Bx(1,j)],[Ay(1,i),By(1,j)],'color','r','LineWidth',4,'LineStyle','-');
            h.Color = [h.Color 0.4];
        end
    end
end

xRange=[-8.1,4.1];
yRange=[-5.1,2.1];
[X,Y] = meshgrid(xRange(1,1):0.05:xRange(1,2),yRange(1,1):0.05:yRange(1,2));
[pen,assignment]=userPenaltyVD(X,Y,sol2,Ax,Ay,Bx,By);
cd(root)
h=image(xRange,yRange,pen,'CDataMapping','scaled');
uistack(h,'bottom')
colorbar
f5.set("Position",[680,177,720,450],'Units','pixels')
[~,I]=max(pen,[],'all');
maxPenY=floor(I/size(pen,1))+1;
maxPenX=mod(I,size(pen,1));
% text(X(maxPenX,maxPenY),Y(maxPenX,maxPenY),num2str(pen(maxPenX,maxPenY)));
% annotation('textarrow',X(maxPenX,maxPenY),Y(maxPenX,maxPenY),'string',num2str(pen(maxPenX,maxPenY)))
% text(Ax(1,1),Ay(1,1),num2str(ASitePenaltySol2(1,1)));
% text(Bx(1,1),By(1,1),num2str(BSitePenaltySol2(1,1)));

hold(gca,'off');

% Create colorbar
colorbar(gca,'Position',...
    [0.86870897155361 0.190817790530846 0.0218818380743983 0.654232424677188],...
    'FontName','Times New Roman');

% Create arrow
annotation(f5,'arrow',[0.403719912472647 0.377461706783369],...
    [0.733576757532281 0.681492109038737]);

% Create textbox
annotation(f5,'textbox',...
    [0.382838074398249 0.734446199359648 0.16 0.088],...
    'String',{'Max site penalty:','4.1332'},...
    'FontName','Times New Roman',...
    'BackgroundColor',[0.901960784313726 0.901960784313726 0.901960784313726]);

% Create arrow
annotation(f5,'arrow',[0.434354485776803 0.389496717724286],...
    [0.326116212338595 0.338593974175037]);

% Create textbox
annotation(f5,'textbox',...
    [0.434260393873084 0.305510321086727 0.163 0.089],...
    'String',{'Max user penalty:','7.5058'},...
    'FontName','Times New Roman',...
    'BackgroundColor',[0.901960784313726 0.901960784313726 0.901960784313726]);

fig=gcf;
fig.Color=[1,1,1];

ax = gca;
xlim([-8.3,4.8])
ylim([-5.3,2.3])
% ax.XAxis.Visible = 'off';
% ax.YAxis.Visible = 'off';
exportgraphics(gcf, 'maxSiteUser2.pdf','ContentType','vector')