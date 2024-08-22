function [pen,assignment]=userPenaltyVD(X,Y,sol,x,y,xp,yp)
c = jet(size(sol,1));
pen(size(X,1),size(X,2))=0;
assignment(size(X,1),size(X,2))=0;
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
% disp('!!!')
for i=1:size(X,1)
    for j=1:size(X,2)
        minDistS=inf;
        indexS=-1;
        for s=1:size(x,2)
            dist=pdist([x(1,s),y(1,s);X(i,j),Y(i,j)]);
            if dist<minDistS
                minDistS=dist;
                indexS=s;
            end
        end
        minDistG=inf;
        indexG=-1;
        for g=1:size(y,2)
            dist=pdist([xp(1,g),yp(1,g);X(i,j),Y(i,j)]);
            if dist<minDistG
                minDistG=dist;
                indexG=g;
            end
        end
        if minDistS<minDistG
            indexGNN=indexG;
            indexG=-1;
        else
            indexSNN=indexS;
            indexS=-1;
        end
        if indexS>-1
            indexG=find(sol(indexS,:)>0);
            maxPenVal=-inf;
            for m=1:size(indexG,2)
                pV=pdist([xp(1,indexG(1,m)),yp(1,indexG(1,m));X(i,j),Y(i,j)])/pdist([xp(1,indexGNN),yp(1,indexGNN);X(i,j),Y(i,j)]);
                if pV>maxPenVal
                    maxPenVal=pV;
                end
            end
            penVal=maxPenVal;
            % penVal=pdist([xp(1,indexG),yp(1,indexG);X(i,j),Y(i,j)])/pdist([xp(1,indexGNN),yp(1,indexGNN);X(i,j),Y(i,j)]);
        else
            indexS=find(sol(:,indexG)>0);
            maxPenVal=-inf;
            for m=1:size(indexS,2)
                pV=pdist([x(1,indexS(1,m)),y(1,indexS(1,m));X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
                if pV>maxPenVal
                    maxPenVal=pV;
                end
            end
            penVal=maxPenVal;
            % penVal=pdist([x(1,indexS),y(1,indexS);X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
        end
        pen(i,j)=penVal;
        assignment(i,j)=clusters(indexS(1,1),indexG(1,1));
    end
end
figure(3)
clf
hold on
image(assignment)
colormap(c);
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
colorIndicesN(size(x,2))=0;
for s=1:size(x,2)
    indices=find(clusters(s,:)>0);
    colorIndicesN(1,s)=clusters(s,indices(1,1));
end
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(colorIndicesN,:),'filled');
s.MarkerEdgeColor = 'k';

for s=1:size(x,2)
    indices=find(clusters(s,:)>0);
    for m=1:size(indices,2)
        clusterVal=clusters(s,indices(1,m));
        line([x(1,s),xp(1,indices(1,m))]*size(assignment,1),[y(1,s),yp(1,indices(1,m))]*size(assignment,2),'Color','k','LineWidth',3.3)
        line([x(1,s),xp(1,indices(1,m))]*size(assignment,1),[y(1,s),yp(1,indices(1,m))]*size(assignment,2),'Color',c(clusterVal,:),'LineWidth',3)
    end
end
colorIndicesNP=[];
colorIndicesNP(size(x,2))=0;
for g=1:size(xp,2)
    indices=find(clusters(:,g)>0);
    colorIndicesNP(1,g)=clusters(indices(1,1),g);
end
s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(colorIndicesNP,:),'filled');
s.MarkerEdgeColor = 'w';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])

figure(4)
clf
hold on
imagesc(pen)
cp = jet(1000);
colormap(cp);
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
colorIndicesN=[];
colorIndicesN(size(x,2))=0;
for s=1:size(x,2)
    indices=find(clusters(s,:)>0);
    colorIndicesN(1,s)=clusters(s,indices(1,1));
end
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(colorIndicesN,:),'filled');
s.MarkerEdgeColor = 'k';

for s=1:size(x,2)
    indices=find(clusters(s,:)>0);
    for m=1:size(indices,2)
        clusterVal=clusters(s,indices(1,m));
        line([x(1,s),xp(1,indices(1,m))]*size(assignment,1),[y(1,s),yp(1,indices(1,m))]*size(assignment,2),'Color','k','LineWidth',3.3)
        line([x(1,s),xp(1,indices(1,m))]*size(assignment,1),[y(1,s),yp(1,indices(1,m))]*size(assignment,2),'Color',c(clusterVal,:),'LineWidth',3)
    end
end
colorIndicesNP=[];
colorIndicesNP(size(x,2))=0;
for g=1:size(xp,2)
    indices=find(clusters(:,g)>0);
    colorIndicesNP(1,g)=clusters(indices(1,1),g);
end
s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(colorIndicesNP,:),'filled');
s.MarkerEdgeColor = 'w';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])
% disp('!!!')