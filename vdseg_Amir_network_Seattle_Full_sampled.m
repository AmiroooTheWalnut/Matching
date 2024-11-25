clc
clear 'all'

global n ;
global nPnts  ;

global MaxPenV %Max Pen on a vertex 
global Ap;
global Bp;

global permut_Min_Sum_Euc ;  %This is the matching that minimizes  $$\sum_{p_i,q_j\in M}  distance(p_i,q_j) $$
global permut_Min_Sum_Pen ;  %This is the matching that minimizes  $$\sum_{p_i,q_j\in M}  w(s_i,g_j)$,  where $(s_i, q_j)=\max( s_i/ \delta(s_i, G), g_j/delta( g_j, S)$
%global permut_Min_Sum_Squares ;
global permut_Min_BN_Euc
global permut_Min_BN_Pen;
global permut_Min_BN_Pen_Param;
global permut_Min_BN_Sum_Pen;

global q_Min_BN_Sum_Pen;

global q_Added_Pen ;  %The cost is the round-trip walk to gym and store, and the VD is w resapect to the segment (matched pair)  that takes mi distance to reach.
%   The matching is the same one used in permut_Min_Sum_Pen

global q_Min_Sum_Squares;

global q_Min_Sum_Euc ;
global q_Min_Sum_Pen ;
global q_Min_BN_Pen ;
global q_Min_BN_Euc ; 
global q_Min_BN_Pen_Param;
global exitflag3;
global WP;

addpath("MeasuresAndUtils")

%$distsShops=readmatrix('NetworkDistances\shopsNodesDistances.csv');
%distsSchools=readmatrix('NetworkDistances\schoolsNodesDistances.csv');


distsShops=readmatrix('shopsNodesDistances_Seattle_Full_sample.csv');
distsSchools=readmatrix('schoolsNodesDistances_Seattle_Full_sample.csv');


shopIndices(1,size(distsShops,1))=0;
schoolIndices(1,size(distsSchools,1))=0;

for sh=1:size(distsShops,1)
    minVal=10000;
    minIndex=-1;
    isZeroDistFound=0;
    for i=1:size(distsShops,2)
        if distsShops(sh,i)==0
            isZeroDistFound=1;
            isFound=0;
            for m=1:size(shopIndices,2)
                if i==shopIndices(1,m)
                    isFound=1;
                end
            end
            if isFound==0
                shopIndices(1,sh)=i;
                break;
            end
        elseif minVal>distsShops(sh,i)
            minVal=distsShops(sh,i);
            minIndex=i;
        end
    end
    if isZeroDistFound==0
        shopIndices(1,sh)=minIndex;
    end
end

for sch=1:size(distsSchools,1)
    minVal=10000;
    minIndex=-1;
    isZeroDistFound=0;
    for i=1:size(distsSchools,2)
        if distsSchools(sch,i)==0
            isFound=0;
            for m=1:size(schoolIndices,2)
                if i==schoolIndices(1,m)
                    isFound=1;
                end
            end
            if isFound==0
                schoolIndices(1,sch)=i;
                break;
            end
        elseif minVal>distsSchools(sch,i)
            minVal=distsSchools(sch,i);
            minIndex=i;
        end
    end
    if isZeroDistFound==0
        schoolIndices(1,sch)=minIndex;
    end
end

n=120;

rng(8);

% CreateInput;

numShops=4;
numGyms=4;
% shops=rand(numShops,2);
% gyms=rand(numGyms,2);
% Ap=shops;
% Bp=gyms;


nPnts = numShops;

[permut_Min_BN_Pen, MaxPenV]= Min_BN_Pen_network( shopIndices,schoolIndices ,distsShops,distsSchools);
sprintf("computed Bottleneck Pen   \n\n",'color','red')


for r=max(1,MaxPenV):0.01:(2*MaxPenV+1) 
  [permut_Min_BN_Pen_Param,exitflag, MaxBNPenParamV] =Min_BN_Pen_Param_network( shopIndices,schoolIndices ,distsShops,distsSchools, r );
  if exitflag==1 
    break ;
  end 
end


% DOES IT MAKE SENSE TO CONVERT?
% permut_Min_Sum_Euc=     Min_Sum_Euclidean_Matching_network( shopIndices,schoolIndices );
% disp("computed Min Sum Euc \n\n")

permut_Min_Sum_Pen=     Min_Sum_Penalty_Matching_network( shopIndices,schoolIndices ,distsShops,distsSchools );
disp("computed Min Sum Euc \n\n")

% DOES IT MAKE SENSE TO CONVERT?
% permut_Min_BN_Euc= Min_BN_Euc_network( shopIndices,schoolIndices ); %Bottleneck
% sprintf("computed Bottleneck Euc   \n\n")

[permut_Min_BN_Pen, MaxPenV]= Min_BN_Pen_network( shopIndices,schoolIndices ,distsShops,distsSchools );
sprintf("computed Bottleneck Pen   \n\n",'color','red')


permut_Min_BN_Sum_Pen = Min_BN_Sum_Pen_network( shopIndices,schoolIndices ,distsShops,distsSchools );
sprintf("computed BN  Sum Pen Pen   \n\n",'color','red')
%The weight of an edge is the sum of vertices's weights




% q_Min_Sum_Euc=      zeros(n,n,2) ;
% q_Min_BN_Pen=      zeros(n,n,2) ;
% q_Min_Sum_Pen=     zeros(n,n,2) ;
% q_Min_BN_Euc=         zeros(n,n,2) ;
% q_Min_BN_Param=         zeros(n,n,2) ;

sprintf("computed Bottleneck Penalties   \n\n")

% q_Added_Pen  =        zeros(n,n,2) ;
%   PP_Min_Sum_EucA =  zeros(1,nPnts);
%  PP_Min_Sum_PenB ;   zeros(1,nPnts);
%  PP_Min_Sum_SquaresB=zeros(1,nPnts);
%  PP_Min_BN_Euc=zeros(1,nPnts);
%  PP_Min_BN_Pen=zeros(1,nPnts);




%figure(1) ; clf(1)
%setappdata(gcf, 'SubplotDefaultAxesLocation', [0, 0, 1, 1]);


nNetwork=size(distsShops,2);
for i=1:nNetwork
    dA = distsShops(:,i);
    dB = distsSchools(:,i);
    [mdA imdA]=min(dA) ; [mdB imdB] = min(dB);

    [u v]=min( max(    [dA /mdA, dB/mdB ] , [], 2));
    q0(i,[1 2])=[u v];

    % dB=  ((x-Bp(permut_Min_Sum_Euc(:),2)).^2 + (y-Bp(permut_Min_Sum_Euc(:),1)).^2 ).^0.5;
    % mdA=min(dA) ; mdB = min(dB);
    % [u v]=min( max(    [dA /mdA, dB/mdB ] , [], 2)) ;
    % q_Min_Sum_Euc(i,[1 2])=[u v];

    dB=  distsSchools(permut_Min_Sum_Pen(:),i);
    [u v]=min( max(    [dA/mdA , dB/mdB ] , [], 2)) ;
    q_Min_Sum_Pen(i,[1 2])=[u v];

    dB=  distsSchools(permut_Min_BN_Sum_Pen(:),i);
    [u v]=min((dA+dB)/(mdA+mdB));  %Q ADDED _ NOTE THE DIFFERENCE
    q_Added_Pen_1(i,[1 2])=[u v];

    % dB=  ((x-Bp(permut_Min_Sum_Euc(:),2)).^2 + (y-Bp( permut_Min_Sum_Euc(:),1)).^2 ).^0.5;
    % [u v]=min((dA+dB)/(mdA+mdB));  %Q ADDED _ NOTE THE DIFFERENCE
    % q_Added_Pen_2(i,[1 2])=[u v];

    dB=  distsSchools(permut_Min_BN_Pen(:),i);
    [u v]=min( max(    [dA/mdA , dB/mdB ] , [], 2)) ;
    q_Min_BN_Pen(i,[1 2])=[u v];

    dB=  distsSchools(permut_Min_BN_Pen_Param(:),i);
    [u v]=min( max(    [dA/mdA , dB/mdB ] , [], 2)) ;
    q_Min_BN_Pen_Param(i,[1 2])=[u v];
end

% nodeConnections=table2array(readtable('nodeConnections.csv'));
nodeLocations=table2array(readtable('nodeLocations_Seattle_Full_sample.csv'));

geoNodeFile=[];
for i=1:size(shopIndices,2)
    geoNodeFile(size(geoNodeFile,1)+1,:)=[nodeLocations(shopIndices(1,i),:),nodeLocations(schoolIndices(1,i),:)];
end
writematrix(geoNodeFile,'geoNodeFile_Seattle.csv');

% figure(1)
% clf
% hold on
% temp=max(q_Added_Pen_1);
% c = hsv(temp(1,2));
% for i=1:size(nodeConnections,1)
%     for j=1:size(nodeConnections,2)
%         if nodeConnections(i,j)==1
%             x=[nodeLocations(i,1),nodeLocations(j,1)];
%             y=[nodeLocations(i,2),nodeLocations(j,2)];
%             line(x,y,'Color',c(q_Added_Pen_1(i,2),:))
%         end
%     end
% end
% q_Added_Pen_1_MAX=max(q_Added_Pen_1)
% shopXs=nodeLocations(shopIndices,1);
% shopYs=nodeLocations(shopIndices,2);
% for i=1:size(shopXs,1)
%     scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(permut_Min_BN_Sum_Pen(i),:),'LineWidth',2)
% end
% schoolXs=nodeLocations(schoolIndices,1);
% schoolYs=nodeLocations(schoolIndices,2);
% for i=1:size(schoolXs,1)
%     scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permut_Min_BN_Sum_Pen(i),:),'LineWidth',2)
% end
% 
% figure(2)
% clf
% hold on
% temp=max(q_Min_BN_Pen);
% for i=1:size(nodeConnections,1)
%     for j=1:size(nodeConnections,2)
%         if nodeConnections(i,j)==1
%             x=[nodeLocations(i,1),nodeLocations(j,1)];
%             y=[nodeLocations(i,2),nodeLocations(j,2)];
%             line(x,y,'Color',c(q_Min_BN_Pen(i,2),:))
%         end
%     end
% end
% q_Min_BN_Pen_MAX=max(q_Min_BN_Pen)
% shopXs=nodeLocations(shopIndices,1);
% shopYs=nodeLocations(shopIndices,2);
% for i=1:size(shopXs,1)
%     scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(permut_Min_BN_Pen(i),:),'LineWidth',2)
% end
% schoolXs=nodeLocations(schoolIndices,1);
% schoolYs=nodeLocations(schoolIndices,2);
% for i=1:size(schoolXs,1)
%     scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permut_Min_BN_Pen(i),:),'LineWidth',2)
% end
% 
% figure(3)
% clf
% hold on
% temp=max(q_Min_BN_Pen_Param);
% for i=1:size(nodeConnections,1)
%     for j=1:size(nodeConnections,2)
%         if nodeConnections(i,j)==1
%             x=[nodeLocations(i,1),nodeLocations(j,1)];
%             y=[nodeLocations(i,2),nodeLocations(j,2)];
%             line(x,y,'Color',c(q_Min_BN_Pen_Param(i,2),:))
%         end
%     end
% end
% q_Min_BN_Pen_Param_MAX=max(q_Min_BN_Pen_Param)
% shopXs=nodeLocations(shopIndices,1);
% shopYs=nodeLocations(shopIndices,2);
% for i=1:size(shopXs,1)
%     scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(permut_Min_BN_Pen_Param(i),:),'LineWidth',2)
% end
% schoolXs=nodeLocations(schoolIndices,1);
% schoolYs=nodeLocations(schoolIndices,2);
% for i=1:size(schoolXs,1)
%     scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permut_Min_BN_Pen_Param(i),:),'LineWidth',2)
% end
% 
% figure(4)
% clf
% hold on
% temp=max(q_Min_Sum_Pen);
% for i=1:size(nodeConnections,1)
%     for j=1:size(nodeConnections,2)
%         if nodeConnections(i,j)==1
%             x=[nodeLocations(i,1),nodeLocations(j,1)];
%             y=[nodeLocations(i,2),nodeLocations(j,2)];
%             line(x,y,'Color',c(q_Min_Sum_Pen(i,2),:))
%         end
%     end
% end
% q_Min_Sum_Pen_MAX=max(q_Min_Sum_Pen)
% shopXs=nodeLocations(shopIndices,1);
% shopYs=nodeLocations(shopIndices,2);
% for i=1:size(shopXs,1)
%     scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(permut_Min_Sum_Pen(i),:),'LineWidth',2)
% end
% schoolXs=nodeLocations(schoolIndices,1);
% schoolYs=nodeLocations(schoolIndices,2);
% for i=1:size(schoolXs,1)
%     scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permut_Min_Sum_Pen(i),:),'LineWidth',2)
% end

writematrix(permut_Min_BN_Sum_Pen,'permut_Min_BN_Sum_Pen_Seattle.csv');
writematrix(permut_Min_BN_Pen_Param,'permut_Min_BN_Pen_Param_Seattle.csv');
writematrix(permut_Min_BN_Pen,'permut_Min_BN_Pen_Seattle.csv');
writematrix(permut_Min_Sum_Pen,'permut_Min_Sum_Pen_Seattle.csv');

plotResults(5,q_Added_Pen_1,permut_Min_BN_Sum_Pen,nodeLocations,shopIndices,schoolIndices,'Min\_BN\_Sum\_Pen')
plotResults(8,q_Min_BN_Pen_Param,permut_Min_BN_Pen_Param,nodeLocations,shopIndices,schoolIndices,'Min\_BN\_Pen\_Param')
plotResults(11,q_Min_BN_Pen,permut_Min_BN_Pen,nodeLocations,shopIndices,schoolIndices,'Min\_BN\_Pen')
plotResults(14,q_Min_Sum_Pen,permut_Min_Sum_Pen,nodeLocations,shopIndices,schoolIndices,'Min\_Sum\_Pen')

q_Added_Pen_1(shopIndices,1)
max(q_Added_Pen_1(:,1))

q_Min_BN_Pen_Param(shopIndices,1)
max(q_Min_BN_Pen_Param(:,1))

q_Min_BN_Pen(shopIndices,1)
max(q_Min_BN_Pen(:,1))

q_Min_Sum_Pen(shopIndices,1)
max(q_Min_Sum_Pen(:,1))

disp('DEBUG STOPPING POINT')


function plotResults(figIndex,q,permute,nodeLocations,shopIndices,schoolIndices,name)
[seattleRoads,~,alpha]=imread("SeattleOverlay.png");
seattleRoads=flip(seattleRoads,1);
% tucsonRoads=flip(tucsonRoads,2);
alpha=flip(alpha,1);
% alpha=flip(alpha,2);
figure(figIndex)
clf
hold on
temp=max(q);
x=[];
y=[];
cVals=[];
temp=max(q);
c = hsv(temp(1,2));
for i=1:size(nodeLocations,1)
    x=[x,nodeLocations(i,2)];
    y=[y,nodeLocations(i,1)];
    cVals=[cVals;c(q(i,2),:)];
end
scatter(x,y,[],cVals)
shopXs=nodeLocations(shopIndices,2);
shopYs=nodeLocations(shopIndices,1);
for i=1:size(shopXs,1)
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(i,:),'LineWidth',2)
end
schoolXs=nodeLocations(schoolIndices,2);
schoolYs=nodeLocations(schoolIndices,1);
for i=1:size(schoolXs,1)
    scatter(schoolXs(permute(1,i),1),schoolYs(permute(1,i),1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(i,:),'LineWidth',2)
end
for i=1:size(permute,2)
    line([shopXs(i),schoolXs(permute(1,i))],[shopYs(i),schoolYs(permute(1,i))],'Color',c(i,:),'LineWidth',2)
end
title(name)

figure(figIndex+1)
clf
hold on
numCells=300;
minLat=min(nodeLocations(:,1));
maxLat=max(nodeLocations(:,1));
minLon=min(nodeLocations(:,2));
maxLon=max(nodeLocations(:,2));
img(numCells,numCells,3)=0;
imgIndices=cell(numCells,numCells);
for i=1:size(nodeLocations,1)
    mapX=1+floor(((nodeLocations(i,1)-minLat)/(maxLat-minLat))*(numCells-1));
    mapY=1+floor(((nodeLocations(i,2)-minLon)/(maxLon-minLon))*(numCells-1));
    imgIndices{mapX,mapY}=[imgIndices{mapX,mapY},q(i,2)];
end
for i=1:size(imgIndices,1)
    for j=1:size(imgIndices,2)
        index=mode(imgIndices{i,j});
        if isnan(index)==false
            img(i,j,:)=c(index,:);
        end
    end
end
image(img,'XData',[minLon+0.014,maxLon],'YData',[minLat+0.012,maxLat-0.005])
image(seattleRoads,'XData',[minLon,maxLon],'YData',[minLat,maxLat],'AlphaData',alpha,'AlphaData',0.26)
for i=1:size(shopXs,1)
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(i,:),'LineWidth',2)
end
for i=1:size(schoolXs,1)
    scatter(schoolXs(permute(1,i),1),schoolYs(permute(1,i),1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permute(i),:),'LineWidth',2)
end
for i=1:size(permute,2)
    line([shopXs(i),schoolXs(permute(1,i))],[shopYs(i),schoolYs(permute(1,i))],'Color',c(permute(i),:),'LineWidth',2)
end
title(name)

figure(figIndex+2)
clf
hold on
numCells=300;
minLat=min(nodeLocations(:,1));
maxLat=max(nodeLocations(:,1));
minLon=min(nodeLocations(:,2));
maxLon=max(nodeLocations(:,2));
img_p(numCells,numCells)=0;
penalties=cell(numCells,numCells);
for i=1:size(nodeLocations,1)
    mapX=1+floor(((nodeLocations(i,1)-minLat)/(maxLat-minLat))*(numCells-1));
    mapY=1+floor(((nodeLocations(i,2)-minLon)/(maxLon-minLon))*(numCells-1));
    penalties{mapX,mapY}=[penalties{mapX,mapY},q(i,1)];
end
for i=1:size(penalties,1)
    for j=1:size(penalties,2)
        val=mean(penalties{i,j});
        if isnan(val)==false
            img_p(i,j)=val;
        end
    end
end
imagesc(img_p,'XData',[minLon+0.014,maxLon],'YData',[minLat+0.012,maxLat-0.005])
image(seattleRoads,'XData',[minLon,maxLon],'YData',[minLat,maxLat],'AlphaData',alpha,'AlphaData',0.1)
for i=1:size(shopXs,1)
    scatter(shopXs(permute(1,i),1),shopYs(permute(1,i),1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(permute(i),:),'LineWidth',2)
end
for i=1:size(schoolXs,1)
    scatter(schoolXs(permute(1,i),1),schoolYs(permute(1,i),1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(permute(i),:),'LineWidth',2)
end
for i=1:size(permute,2)
    % line([shopXs(permute(1,i)),schoolXs(permute(1,i))],[shopYs(permute(1,i)),schoolYs(permute(1,i))],'Color',c(permute(i),:),'LineWidth',2)
    line([shopXs(i),schoolXs(permute(1,i))],[shopYs(i),schoolYs(permute(1,i))],'Color',c(permute(i),:),'LineWidth',2)
end
title(name)
colorbar
end