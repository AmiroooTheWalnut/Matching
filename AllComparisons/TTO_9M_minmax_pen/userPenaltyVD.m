function [pen,assignment]=userPenaltyVD(X,Y,sol,x,y,xp,yp,solAlt)
%solAlt: same size as 'sol', if 0x0, then assumed strong connection of sol,
%if same size to 'sol', then 'sol' is x_{ij} and 'solAlt' is x_{ji}
if size(solAlt,1)>0
    solOrig=sol;
    sol=solOrig+solAlt;
end
% rng(5)
% offset=3;
% colors = jet(size(sol,1)+offset);
% colors = colors(offset-1:size(sol,1)+offset,:);
% colors = colors*1.1;
% colors(colors>1)=1;
% idxes=randperm(size(colors,1));
% colors=colors(idxes,:);
% % c = parula(size(sol,1));
pen(size(X,1),size(X,2))=0;
assignment(size(X,1),size(X,2))=0;
clusters(size(sol,1),size(sol,2))=0;
clColumns=sum(sol,1);
clRows=sum(sol,2);
clValue=1;
numSites=size(sol,1);% Assuming symmetry of n and np
for i=1:size(sol,1)
    for j=1:size(sol,2)
        % if i==5 && j==5
        %     disp('!!! DEBUG')
        % end
        if sol(i,j)==1
            indicesRow=find(sol(i,:)>0);
            indicesCol=find(sol(:,j)>0);
            for m=1:size(indicesRow,2)
                if clusters(i,indicesRow(1,m))~=0
                    foundClusterIndex=clusters(i,indicesRow(1,m));
                    indicesToReplace=find(clusters==foundClusterIndex);
                    for q=1:size(indicesToReplace,1)
                        c=floor((indicesToReplace(q,1)-1)/(numSites))+1;
                        r=mod(indicesToReplace(q,1)-1,numSites)+1;
                        clusters(r,c)=clValue;
                    end
                    clusters(i,indicesRow(1,m))=clValue;
                else
                    clusters(i,indicesRow(1,m))=clValue;
                end
            end
            for p=1:size(indicesCol,1)
                if clusters(indicesCol(p,1),j)~=0
                    foundClusterIndex=clusters(indicesCol(p,1),j);
                    indicesToReplace=find(clusters==foundClusterIndex);
                    for q=1:size(indicesToReplace,1)
                        c=floor((indicesToReplace(q,1)-1)/(numSites))+1;
                        r=mod(indicesToReplace(q,1)-1,numSites)+1;
                        clusters(r,c)=clValue;
                    end
                    clusters(indicesCol(p,1),j)=clValue;
                else
                    clusters(indicesCol(p,1),j)=clValue;
                end
            end
            clValue=clValue+1;
            % if clRows(i,1)==1 && clColumns(1,j)==1
            %     clusters(i,j)=clValue;
            %     clValue=clValue+1;
            % else
            %     if clRows(i,1)>1
            %         indices=find(sol(i,:)>0);
            %
            %         if clusters(i,indices(1,1))==0 && clusters(i,indices(1,2))==0
            %             clusters(i,indices(1,1))=clValue;
            %             clusters(i,indices(1,2))=clValue;
            %             clValue=clValue+1;
            %         end
            %     end
            %     if clColumns(1,j)>1
            %         indices=find(sol(:,j)>0);
            %
            %         if clusters(indices(1,1),j)==0 && clusters(indices(2,1),j)==0
            %             clusters(indices(1,1),j)=clValue;
            %             clusters(indices(2,1),j)=clValue;
            %             clValue=clValue+1;
            %         end
            %     end
            % end
        end
    end
end
clustersRaw=unique(clusters);
clusterCounter=1;
for i=1:size(clustersRaw,1)
    if clustersRaw(i,1)~=0
        indicesToReplace=find(clusters==clustersRaw(i,1));
        for q=1:size(indicesToReplace,1)
            c=floor((indicesToReplace(q,1)-1)/(numSites))+1;
            r=mod(indicesToReplace(q,1)-1,numSites)+1;
            clusters(r,c)=clusterCounter;
        end
        clusterCounter=clusterCounter+1;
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
            if size(solAlt,1)>0
                indexG=find(solOrig(indexS,:)>0);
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
            end

        else
            if size(solAlt,1)>0
                indexS=find(solAlt(:,indexG)>0);
                maxPenVal=-inf;
                for m=1:size(indexS,1)
                    pV=pdist([x(1,indexS(m,1)),y(1,indexS(m,1));X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
                    if pV>maxPenVal
                        maxPenVal=pV;
                    end
                end
                penVal=maxPenVal;
                % penVal=pdist([x(1,indexS),y(1,indexS);X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
            else
                indexS=find(sol(:,indexG)>0);
                maxPenVal=-inf;
                for m=1:size(indexS,1)
                    pV=pdist([x(1,indexS(m,1)),y(1,indexS(m,1));X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
                    if pV>maxPenVal
                        maxPenVal=pV;
                    end
                end
                penVal=maxPenVal;
                % penVal=pdist([x(1,indexS),y(1,indexS);X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
            end

        end
        % if penVal==-inf
        %     disp('BUG!!!')
        % end
        pen(i,j)=penVal;
        if size(indexG,2)>0 && size(indexS,1)>0
            assignment(i,j)=clusters(indexS(1,1),indexG(1,1));
        end
    end
end
% figure(3)
% clf
% hold on
% image(X(1,:),Y(:,1)',assignment)
% colors=[[0,0,0];colors];
% colormap(colors);
% % set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% % set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',4.5)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',colors(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         colorIndicesN(1,s)=clusters(s,indices(1,m));
%     end
% end
% colorIndicesN=colorIndicesN+1;
% s = scatter(x,y,40,colors(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% s.LineWidth = 6;
% 
% % numClusters=max(max(clusters));
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(x,2)
%     indices=find(clusters(:,g)>0);
%     for m=1:size(indices,1)
%         colorIndicesNP(1,g)=clusters(indices(m,1),g);
%     end
% end
% colorIndicesNP=colorIndicesNP+1;
% s = scatter(xp,yp,40,colors(colorIndicesNP,:),'filled');
% s.MarkerEdgeColor = 'w';
% s.LineWidth = 6;
% s.Marker="^";
% xlim([min(X(1,:)),max(X(1,:))])
% ylim([min(Y(:,1)),max(Y(:,1))])
% daspect([1,1,1])
% 
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')
% 
% figure(4)
% clf
% hold on
% imagesc(pen)
% cp = jet(1000);
% colormap(cp);
% set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% colorIndicesN=[];
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         colorIndicesN(1,s)=clusters(s,indices(1,m));
%     end
% end
% colorIndicesN=colorIndicesN+1;
% s = scatter(x,y,40,colors(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',3.3)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',colors(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(xp,2)
%     indices=find(clusters(:,g)>0);
%     for m=1:size(indices,1)
%         colorIndicesNP(1,g)=clusters(indices(m,1),g);
%     end
% end
% colorIndicesNP=colorIndicesNP+1;
% s = scatter(xp,yp,40,colors(colorIndicesNP,:),'filled');
% s.MarkerEdgeColor = 'w';
% xlim([0,1])
% ylim([0,1])
% 
% daspect([1,1,1])
% 
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')
% 
% figure(5)
% clf
% hold on
% image(X(1,:),Y(:,1)',pen)
% % colormap(colors);
% % set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% % set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',4.5)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',colors(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         colorIndicesN(1,s)=clusters(s,indices(1,m));
%     end
% end
% colorIndicesN=colorIndicesN+1;
% s = scatter(x,y,40,colors(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% s.LineWidth = 6;
% 
% % numClusters=max(max(clusters));
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(x,2)
%     indices=find(clusters(:,g)>0);
%     for m=1:size(indices,1)
%         colorIndicesNP(1,g)=clusters(indices(m,1),g);
%     end
% end
% colorIndicesNP=colorIndicesNP+1;
% s = scatter(xp,yp,40,colors(colorIndicesNP,:),'filled');
% s.MarkerEdgeColor = 'w';
% s.LineWidth = 6;
% s.Marker="^";
% xlim([min(X(1,:)),max(X(1,:))])
% ylim([min(Y(:,1)),max(Y(:,1))])
% daspect([1,1,1])
% 
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')

% disp('!!!')