clc
clear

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


schoolIndices(1,6)=194;%exception!!!



n=sh;
np=sch;
d_serial(n*np)=0;

d(sh,sch)=0;
for i=1:sh
    for j=1:sch
        d(i,j)=distsSchools(j,shopIndices(1,i));
        id=(i-1)*sch+j;
        d_serial(id)=d(i,j);
    end
end

M=10000;

f=[d_serial'*0.001;zeros(n,1);zeros(np,1);1];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:(n*np)+(n)+(np);

% A((n*np)+(n*np)+(n*np)+(n*np)+n+n+np+np,(n*np)+(n)+(np)+1)=0;
A((n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np),(n*np)+(n)+(np)+1)=0;
B((n*np)+(n*np),1)=0;

Aeq((n)+(np),(n*np)+(n)+(np)+1)=0;
Beq((n)+(np),1)=0;

%For const 1
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        Aeq(i,idx)=1;
        Aeq(i,n*np+i)=-1;
    end
    Beq(i,1)=1;
end
%For const 2
offsetCEQ=n;
for j=1:np
    for i=1:n
        idx=(i-1)*np+j;
        Aeq(offsetCEQ+j,idx)=1;
        Aeq(offsetCEQ+j,n*np+n+j)=-1;
    end
    Beq(offsetCEQ+j,1)=1;
end

%For const 3
offsetC=0;
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        A(offsetC+counter,n*np+i)=1;
        A(offsetC+counter,n*np+n+j)=1;
        B(offsetC+counter,1)=2;
        counter=counter+1;
    end
end

%For const 4
w(n,np)=0;
% dp=d;
% for i=1:n
%     dp(i,i)=100;
% end
for i=1:n
    for j=1:np
        w(i,j)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
        w_g(i,j)=d(i,j)/(min(d(:,j)));
        w_s(i,j)=d(i,j)/(min(d(i,:)));
    end
end
offsetC=(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=w(i,j);
        A(offsetC+counter,(n*np)+(n)+(np)+1)=-1;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

% Const x in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        B(offsetC+counter,1)=1;
        counter=counter+1;
    end
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=-1;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

% Const CH in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np);
for i=1:n
    A(offsetC+i,n*np+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n;
for i=1:np
    A(offsetC+i,n*np+n+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n+np;
for i=1:n
    A(offsetC+i,n*np+i)=-1;
    B(offsetC+i,1)=0;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n+np+n;
for i=1:np
    A(offsetC+i,n*np+n+i)=-1;
    B(offsetC+i,1)=0;
end

ub=ones(1,n*np+n+np)+0.1;
lb=zeros(1,n*np+n+np)-0.1;
ub(1,size(ub,2)+1)=inf;
lb(1,size(lb,2)+1)=0;

options = optimoptions('intlinprog');
% options.Display="none";
[sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,lb,ub,[],options);
if exitflag~=1
    disp('SOLUTION NOT FOUND!!!')
end
% figure(2)
% clf
% hold on

solution(n,np)=0;
for i=1:n
    for j=1:np
        id=(i-1)*np+j;
        solution(i,j)=round(sol(id));
    end
end

% solution=round(reshape(sol(1:n*np),[n,np]));
% scatter(x,y)
% scatter(xp,yp)
% for i=1:n
%     sSol=find(solution(i,:)==1);
%     for m=1:size(sSol,2)
%         text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% end
% for i=1:np
%     gSol=find(solution(:,i)==1);
%     for m=1:size(gSol,1)
%         text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end
% for i=1:n
%     for j=1:np
%         if solution(i,j)==1
%             line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)])
%         end
%     end
% end

matching_sol=solution;
rho=sol(n*np+n+np+1,1);
objVal=fval;
disp(strcat("2-1 obj val: ",num2str(fval)," rho: ",num2str(rho)))

sol=solution;

% assignment(size(X,1),size(X,2))=0;
clusters(size(sol,1),size(sol,2))=0;
clColumns=sum(sol,1);
clRows=sum(sol,2);
clValue=1;
for i=1:size(sol,1)
    for j=1:size(sol,2)
        if sol(i,j)==1
            if clRows(i,1)==1 && clColumns(1,j)==1
                clusters(i,j)=clValue;
                clValue=clValue+1;
            else
                if clRows(i,1)>1
                    indices=find(sol(i,:)>0);
                    if clusters(i,indices(1,1))==0 && clusters(i,indices(1,2))==0
                        clusters(i,indices(1,1))=clValue;
                        clusters(i,indices(1,2))=clValue;
                        clValue=clValue+1;
                    end
                end
                if clColumns(1,j)>1
                    indices=find(sol(:,j)>0);
                    if clusters(indices(1,1),j)==0 && clusters(indices(2,1),j)==0
                        clusters(indices(1,1),j)=clValue;
                        clusters(indices(2,1),j)=clValue;
                        clValue=clValue+1;
                    end
                end
            end
        end
    end
end

disp('!!!')

nNetwork=size(distsShops,2);
v(nNetwork)=0;
u(nNetwork)=0;
for i=1:nNetwork
    dA = distsShops(:,i);
    dB = distsSchools(:,i);
    [mdA imdA]=min(dA) ; [mdB imdB] = min(dB);
    
    minDistBInsideCluster=inf;
    for m=1:size(clusters,2)
        if clusters(imdA,m)>0
            if dB(m,1)<minDistBInsideCluster
                minDistBInsideCluster=dB(m,1);
            end
        end
    end

    minDistAInsideCluster=inf;
    for m=1:size(clusters,1)
        if clusters(m,imdB)>0
            if dA(m,1)<minDistAInsideCluster
                minDistAInsideCluster=dA(m,1);
            end
        end
    end

    if max(mdA,minDistBInsideCluster)<max(mdB,minDistAInsideCluster)
        for m=1:size(clusters,2)
            if clusters(imdA,m)>0
                v(i)=clusters(imdA,m);
                % u(i)=max(mdA,minDistBInsideCluster);
                u(i)=minDistBInsideCluster/mdB;
                break;
            end
        end
    else
        for m=1:size(clusters,1)
            if clusters(m,imdB)>0
                v(i)=clusters(m,imdB);
                % u(i)=max(mdB,minDistAInsideCluster);
                u(i)=minDistAInsideCluster/mdA;
                break;
            end
        end
    end

    % for 
    % index=solution();

    % dB=  distsSchools(permut_Min_BN_Pen(:),i);
    % [u v]=min( max(    [dA/mdA , dB/mdB ] , [], 2)) ;
    % q_Min_BN_Pen(i,[1 2])=[u v];
end

nodeLocations=table2array(readtable('nodeLocations_Seattle_Full_sample.csv'));

figure(5);
h = scatter(nodeLocations(:,2),nodeLocations(:,1), 'filled');
%h = scatter(x, y, 'filled');

% Enable data cursor mode
dcm = datacursormode(gcf);
set(dcm, 'Enable', 'on', 'UpdateFcn', @myupdatefcn);

% Custom function to show index
function txt = myupdatefcn(~, event_obj)
    pos = event_obj.Position; % Get the position of the clicked point
    idx = find(event_obj.Target.XData == pos(1) & event_obj.Target.YData == pos(2)); % Find index
    txt = {['Index: ', num2str(idx)], ...
           ['X: ', num2str(pos(1))], ...
           ['Y: ', num2str(pos(2))]}; % Display index and coordinates
end


% minDist=inf;
% minDistInd=-1;
% for i=1:size(nodeLocations,1)
%     if abs(nodeLocations(i,2)-(-110.983))<minDist
%         minDist=abs(nodeLocations(i,2)-(-110.983));
%         minDistInd=i;
%     end
% end

[seattleRoads,~,alpha]=imread("SeattleOverlay.png");
seattleRoads=flip(seattleRoads,1);
alpha=flip(alpha,1);

q=[u;v]';

figure(1)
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
    for j=1:size(clusters(i,:),2)
        if clusters(i,j)>0
            idx=clusters(i,j);
            break;
        end
    end
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
schoolXs=nodeLocations(schoolIndices,2);
schoolYs=nodeLocations(schoolIndices,1);
for i=1:size(schoolXs,1)
    for j=1:size(clusters(:,i),1)
        if clusters(j,i)>0
            idx=clusters(j,i);
            break;
        end
    end
    scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(clusters,1)
    for j=1:size(clusters,2)
        if clusters(i,j)>0
            line([shopXs(i),schoolXs(j)],[shopYs(i),schoolYs(j)],'Color',c(clusters(i,j),:),'LineWidth',2)
        end
    end
end
% for i=1:size(permute,2)
%     line([shopXs(i),schoolXs(permute(1,i))],[shopYs(i),schoolYs(permute(1,i))],'Color',c(i,:),'LineWidth',2)
% end
title("Seattle TTO")

f=figure(2);
f.Position = [100 100 540 420];
clf
hold on
numCells=60;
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
% image(img,'XData',[minLon,maxLon],'YData',[minLat,maxLat])
image(seattleRoads,'XData',[minLon,maxLon],'YData',[minLat,maxLat],'AlphaData',alpha,'AlphaData',0.4)
for i=1:size(shopXs,1)
    for j=1:size(clusters(i,:),2)
        if clusters(i,j)>0
            idx=clusters(i,j);
            break;
        end
    end
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(schoolXs,1)
    for j=1:size(clusters(:,i),1)
        if clusters(j,i)>0
            idx=clusters(j,i);
            break;
        end
    end
    scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(clusters,1)
    for j=1:size(clusters,2)
        if clusters(i,j)>0
            line([shopXs(i),schoolXs(j)],[shopYs(i),schoolYs(j)],'Color',c(clusters(i,j),:),'LineWidth',2)
        end
    end
end
title("Seattle OOM")

ylabel("Latitude")
xlabel("Longitude")

ax = gca;
ax.YGrid = 'on';
ax.FontSize = 12; 
%ax.FontName = 'times';
ax.FontWeight = 'bold';

set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

daspect([1,1,1])

xlim([-111.061,-110.733])
ylim([32.08,32.3388])

exportgraphics(gcf,'seattle_OOM.pdf','ContentType','vector')

figure(3)
clf
hold on
numCells=50;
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
imagesc(img_p,'XData',[minLon,maxLon],'YData',[minLat,maxLat])
image(seattleRoads,'XData',[minLon,maxLon],'YData',[minLat,maxLat],'AlphaData',alpha,'AlphaData',0.1)
for i=1:size(shopXs,1)
    for j=1:size(clusters(i,:),2)
        if clusters(i,j)>0
            idx=clusters(i,j);
            break;
        end
    end
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(schoolXs,1)
    for j=1:size(clusters(:,i),1)
        if clusters(j,i)>0
            idx=clusters(j,i);
            break;
        end
    end
    scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(clusters,1)
    for j=1:size(clusters,2)
        if clusters(i,j)>0
            line([shopXs(i),schoolXs(j)],[shopYs(i),schoolYs(j)],'Color',c(clusters(i,j),:),'LineWidth',2)
        end
    end
end
title("Seattle TTO")
colorbar

disp('!!!')