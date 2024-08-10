function [pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp)
c = jet(size(sol,1));
pen(size(X,1),size(X,2))=0;
assignment(size(X,1),size(X,2))=0;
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
                assignment(i,j)=s;
             end
        end
        pen(i,j)=minPenVal;
        % assignment(i,j)=indexG;
    end
end
figure(1)
clf
hold on
imagesc(assignment)
colormap(c);
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(1:size(sol,1),:),'filled');
s.MarkerEdgeColor = 'b';
gOrder(1,size(x,2))=0;
gOrder_p(1,size(x,2))=0;
for s=1:size(x,2)
    f=find(sol(s,:)>0);
    f_p=find(sol(s,:)>0);
    if size(f,2)==1
        gOrder(1,s)=find(sol(s,:)>0);
        gOrder_p(1,s)=find(sol(:,s)>0);
        line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color','k','LineWidth',3.3)
        line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color',c(s,:),'LineWidth',3)
        % text(x(1,s)*size(assignment,1),y(1,s)*size(assignment,2),num2str(s))
        % text(xp(1,gOrder(1,s))*size(assignment,1),yp(1,gOrder(1,s))*size(assignment,2),num2str(gOrder(1,s)))
    else
        
    end
    
end
s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(gOrder_p,:),'filled');
s.MarkerEdgeColor = 'r';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])

figure(2)
clf
hold on
imagesc(pen)
cp = jet(1000);
colormap(cp);
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(1:size(sol,1),:),'filled');
s.MarkerEdgeColor = 'b';
gOrder(1,size(x,2))=0;
gOrder_p(1,size(x,2))=0;
for s=1:size(x,2)
    gOrder(1,s)=find(sol(s,:)>0);
    gOrder_p(1,s)=find(sol(:,s)>0);
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color','k','LineWidth',3.3)
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color',c(s,:),'LineWidth',3)
    % text(x(1,s)*size(assignment,1),y(1,s)*size(assignment,2),num2str(s))
    % text(xp(1,gOrder(1,s))*size(assignment,1),yp(1,gOrder(1,s))*size(assignment,2),num2str(gOrder(1,s)))
end
s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(gOrder_p,:),'filled');
s.MarkerEdgeColor = 'r';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])
% disp('!!!')