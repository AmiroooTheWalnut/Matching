function [pen,assignment]=userPenaltyVD(X,Y,sol,x,y,xp,yp)
c = jet(size(sol,1));
pen(size(X,1),size(X,2))=0;
assignment(size(X,1),size(X,2))=0;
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
            penVal=pdist([xp(1,indexG),yp(1,indexG);X(i,j),Y(i,j)])/pdist([xp(1,indexGNN),yp(1,indexGNN);X(i,j),Y(i,j)]);
        else
            indexS=find(sol(:,indexG)>0);
            penVal=pdist([x(1,indexS),y(1,indexS);X(i,j),Y(i,j)])/pdist([x(1,indexSNN),y(1,indexSNN);X(i,j),Y(i,j)]);
        end
        pen(i,j)=penVal;
        assignment(i,j)=indexG;
    end
end
figure(3)
clf
hold on
imagesc(assignment)
colormap(c);
gOrder(1,size(x,2))=0;
gOrder_p(1,size(x,2))=0;
for s=1:size(x,2)
    gOrder(1,s)=find(sol(s,:)>0);
    gOrder_p(1,s)=find(sol(:,s)>0);
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color','k','LineWidth',3.3)
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color',c(gOrder(1,s),:),'LineWidth',3)
    % text(x(1,s)*size(assignment,1),y(1,s)*size(assignment,2),num2str(s))
    % text(xp(1,gOrder(1,s))*size(assignment,1),yp(1,gOrder(1,s))*size(assignment,2),num2str(gOrder(1,s)))
end
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(gOrder,:),'filled');
s.MarkerEdgeColor = 'b';

s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(1:size(sol,1),:),'filled');
s.MarkerEdgeColor = 'r';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])

figure(4)
clf
hold on
imagesc(pen)
cp = jet(1000);
colormap(cp);
gOrder(1,size(x,2))=0;
gOrder_p(1,size(x,2))=0;
for s=1:size(x,2)
    gOrder(1,s)=find(sol(s,:)>0);
    gOrder_p(1,s)=find(sol(:,s)>0);
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color','k','LineWidth',3.3)
    line([x(1,s),xp(1,gOrder(1,s))]*size(assignment,1),[y(1,s),yp(1,gOrder(1,s))]*size(assignment,2),'Color',c(gOrder(1,s),:),'LineWidth',3)
    % text(x(1,s)*size(assignment,1),y(1,s)*size(assignment,2),num2str(s))
    % text(xp(1,gOrder(1,s))*size(assignment,1),yp(1,gOrder(1,s))*size(assignment,2),num2str(gOrder(1,s)))
end
set(gca, 'XTick', linspace(1, size(assignment,1), 11), 'XTickLabel', linspace(0, 1, 11));
set(gca, 'YTick', linspace(1, size(assignment,2), 11), 'YTickLabel', linspace(0, 1, 11));
s = scatter(x*size(assignment,1),y*size(assignment,2),40,c(gOrder,:),'filled');
s.MarkerEdgeColor = 'b';

s = scatter(xp*size(assignment,1),yp*size(assignment,2),40,c(1:size(sol,1),:),'filled');
s.MarkerEdgeColor = 'r';
xlim([0,1*size(assignment,1)])
ylim([0,1*size(assignment,2)])
% disp('!!!')