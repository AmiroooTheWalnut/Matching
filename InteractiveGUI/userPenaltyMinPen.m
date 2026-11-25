function [pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp)
% if nargin==7
%     fig1Number=1;
%     fig2Number=2;
%     figMergeNumber=3;
% end
% rng(5)
offset=3;
c = jet(size(sol,1)+offset);
c = c(offset-1:size(sol,1)+offset,:);
c = c*1.1;
c(c>1)=1;
idxes=randperm(size(c,1));
c=c(idxes,:);
% c = parula(size(sol,1));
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
for i=1:size(X,1)
    for j=1:size(X,2)
        minDistSNN=inf;
        indexSNN=-1;
        for s=1:size(x,2)
            dist=pdist([x(1,s),y(1,s);X(i,j),Y(i,j)]);
            if dist<minDistSNN
                minDistSNN=dist;
                indexSNN=s;
            end
        end
        minDistGNN=inf;
        indexGNN=-1;
        for g=1:size(y,2)
            dist=pdist([xp(1,g),yp(1,g);X(i,j),Y(i,j)]);
            if dist<minDistGNN
                minDistGNN=dist;
                indexGNN=g;
            end
        end
        minPenVal=inf;
        for s=1:size(x,2)
             distS=pdist([x(1,s),y(1,s);X(i,j),Y(i,j)]);
             indexG=find(sol(s,:)>0);
             if size(indexG,2)>1
                 maxG=inf;
                for h=1:size(indexG,2)
                    distG=pdist([xp(1,indexG(1,h)),yp(1,indexG(1,h));X(i,j),Y(i,j)]);
                    if distG<maxG
                        maxG=distG;
                    end
                end
                distG=maxG;
             else
                distG=pdist([xp(1,indexG),yp(1,indexG);X(i,j),Y(i,j)]);
             end
             % distG=pdist([xp(1,indexG),yp(1,indexG);X(i,j),Y(i,j)]);
             penaltyValS=distS/minDistSNN;
             penaltyValG=distG/minDistGNN;
             penaltyVal=max(penaltyValS,penaltyValG);
             if penaltyVal<minPenVal
                minPenVal=penaltyVal;
                clusterIndex=find(clusters(s,:)>0);
                assignment(i,j)=clusters(s,clusterIndex(1,1));
             end
        end
        pen(i,j)=minPenVal;
        % assignment(i,j)=indexG;
    end
end
% figure(fig1Number)
% clf
% hold on
% image(X(1,:),Y(:,1)',assignment)
% colormap(c);
% %set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% %set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',4.5)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',c(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     colorIndicesN(1,s)=clusters(s,indices(1,1));
% end
% s = scatter(x,y,40,c(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% s.LineWidth = 6;
% 
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(xp,2)
%     indices=find(clusters(:,g)>0);
%     colorIndicesNP(1,g)=clusters(indices(1,1),g);
% end
% s = scatter(xp,yp,40,c(colorIndicesNP,:),'filled');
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
% hVS=voronoi([x],[y]);
% set(hVS, 'Color',[1,0.6,0], 'LineWidth',6)
% 
% hVG=voronoi([xp],[yp]);
% set(hVG, 'Color',[0,1.0,0], 'LineWidth',6)
% 
% hVp=voronoi([x,xp],[y,yp]);
% set(hVp, 'Color',[0,0.0,0], 'LineWidth',2)
% 
% figure(fig2Number)
% clf
% hold on
% imagesc(X(1,:),Y(:,1)',pen)
% grid on
% set(gca,'GridAlpha',0.8)
% set(gca,'Layer','top')
% cp = jet(1000);
% colormap(cp);
% %set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% %set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% colorIndicesN=[];
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     colorIndicesN(1,s)=clusters(s,indices(1,1));
% end
% s = scatter(x,y,40,c(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',3.3)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',c(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(xp,2)
%     indices=find(clusters(:,g)>0);
%     colorIndicesNP(1,g)=clusters(indices(1,1),g);
% end
% s = scatter(xp,yp,40,c(colorIndicesNP,:),'filled');
% s.MarkerEdgeColor = 'k';
% xlim([min(X(1,:)),max(X(1,:))])
% ylim([min(Y(:,1)),max(Y(:,1))])
% %disp('!!!')
% 
% % [M,I] = max(pen,[],"all")
% 
% [M,I] = max(pen,[],"all","linear");
% [dim1, dim2] = ind2sub(size(pen),I)
% text(dim1,dim2,strcat(num2str(M)))
% ha = annotation('textbox',[0,0,1,1],'String',strcat(num2str(M)),'FitBoxToText','on');
% 
% ha.Parent = gcf().CurrentAxes;
% 
% ha.Position = [dim1,dim2 1 1];
% 
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')
% 
% % maxPen=max(max(pen));
% 
% daspect([1,1,1])
% hVS=voronoi([x],[y]);
% set(hVS, 'Color',[1,0.6,0], 'LineWidth',6)
% 
% hVG=voronoi([xp],[yp]);
% set(hVG, 'Color',[0,1.0,0], 'LineWidth',6)
% 
% hVp=voronoi([x,xp],[y,yp]);
% set(hVp, 'Color',[0,0.0,0], 'LineWidth',2)
% 
% figure(figMergeNumber)
% clf
% hold on
% RGBAssignment=ind2rgb(assignment,c);
% image(RGBAssignment, 'XData', [0 1], 'YData', [0 1]);
% % image(X(1,:),Y(:,1)',assignment)
% % colormap(c);
% %set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% %set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',4.5)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',c(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     colorIndicesN(1,s)=clusters(s,indices(1,1));
% end
% s = scatter(x,y,40,c(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% s.LineWidth = 6;
% 
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(xp,2)
%     indices=find(clusters(:,g)>0);
%     colorIndicesNP(1,g)=clusters(indices(1,1),g);
% end
% s = scatter(xp,yp,40,c(colorIndicesNP,:),'filled');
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
% 
% hSec=imagesc(X(1,:),Y(:,1)',pen);
% hSec.AlphaData = 0.6;
% grid on
% set(gca,'GridAlpha',0.8)
% set(gca,'Layer','top')
% cp = jet(1000);
% colormap(cp);
% %set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
% %set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
% colorIndicesN=[];
% colorIndicesN(size(x,2))=0;
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     colorIndicesN(1,s)=clusters(s,indices(1,1));
% end
% s = scatter(x,y,40,c(colorIndicesN,:),'filled');
% s.MarkerEdgeColor = 'k';
% 
% for s=1:size(x,2)
%     indices=find(clusters(s,:)>0);
%     for m=1:size(indices,2)
%         clusterVal=clusters(s,indices(1,m));
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color','k','LineWidth',3.3)
%         line([x(1,s),xp(1,indices(1,m))],[y(1,s),yp(1,indices(1,m))],'Color',c(clusterVal,:),'LineWidth',3)
%     end
% end
% colorIndicesNP=[];
% colorIndicesNP(size(x,2))=0;
% for g=1:size(xp,2)
%     indices=find(clusters(:,g)>0);
%     colorIndicesNP(1,g)=clusters(indices(1,1),g);
% end
% s = scatter(xp,yp,40,c(colorIndicesNP,:),'filled');
% s.MarkerEdgeColor = 'k';
% xlim([min(X(1,:)),max(X(1,:))])
% ylim([min(Y(:,1)),max(Y(:,1))])
% %disp('!!!')
% 
% % [M,I] = max(pen,[],"all")
% 
% [M,I] = max(pen,[],"all","linear");
% [dim1, dim2] = ind2sub(size(pen),I)
% text(dim1,dim2,strcat(num2str(M)))
% ha = annotation('textbox',[0,0,1,1],'String',strcat(num2str(M)),'FitBoxToText','on');
% 
% ha.Parent = gcf().CurrentAxes;
% 
% ha.Position = [dim1,dim2 1 1];
% 
% set(gca,'FontSize',12)
% set(gca,'FontWeight','bold')
% set(gca,'FontName','times')
% 
% % maxPen=max(max(pen));
% 
% daspect([1,1,1])
% hVS=voronoi([x],[y]);
% set(hVS, 'Color',[1,0.6,0], 'LineWidth',6)
% 
% hVG=voronoi([xp],[yp]);
% set(hVG, 'Color',[0,1.0,0], 'LineWidth',6)
% 
% hVp=voronoi([x,xp],[y,yp]);
% set(hVp, 'Color',[0,0.0,0], 'LineWidth',2)
% 
% 
% %disp('!!!')