clc
clear
rng(7)
n=8;
np=8;
x=rand(1,n);
y=rand(1,n);
xp=rand(1,np);
yp=rand(1,np);
penThresh=2;
userStep=0.005;
selectedEdges(n,np)=0;
selectedEdgesSerialized=configureDictionary("int32","int32");
userCoverage=[];
edgeCounter=1;% TO DISTINGUISH EDGE COVERAGE IN 3D userCoverage VARIABLE
for iterates=1:n*np
    edgeCoverages=[];
    edgeCoverages(n,np)=0;
    edgeCoverageMat=[];
    edgeCoverageMat(n,np,size(0:userStep:1,2),size(0:userStep:1,2))=0;
    for i=1:n
        for j=1:np
            if lookup(selectedEdgesSerialized,int32(i*n+j),FallbackValue=-1)==1
                continue
            end
            coverage=0;
            counterUX=1;
            for ux=0:userStep:1
                counterUY=1;
                for uy=0:userStep:1
                    minDistN=100000;
                    minDistNP=100000;
                    for ip=1:n
                        for jp=1:np
                            distNSearchNearest=sqrt((x(1,ip)-ux)^2+(y(1,ip)-uy)^2);
                            distNPSearchNearest=sqrt((xp(1,jp)-ux)^2+(yp(1,jp)-uy)^2);
                            if distNSearchNearest<minDistN
                                minDistN=distNSearchNearest;
                            end
                            if distNPSearchNearest<minDistNP
                                minDistNP=distNPSearchNearest;
                            end
                        end
                    end
                    distN=sqrt((x(1,i)-ux)^2+(y(1,i)-uy)^2);
                    distNP=sqrt((xp(1,j)-ux)^2+(yp(1,j)-uy)^2);
                    pen=max([distN/minDistN,distNP/minDistNP]);
                    if pen<=penThresh
                        coverage=coverage+1;
                        edgeCoverageMat(i,j,counterUX,counterUY)=1;
                    end
                    counterUY=counterUY+1;
                end
                counterUX=counterUX+1;
            end
            edgeCoverages(i,j)=coverage;

        end
    end
    [~,I]=max(edgeCoverages,[],'all');
    r=mod((I-1),np)+1;
    c=floor((I-1)/n)+1;
    selectedEdgesSerialized(int32(r*n+c))=int32(1);
    selectedEdges(r,c)=edgeCounter;
    userCoverage(:,:,edgeCounter)=edgeCoverageMat(r,c,:,:);
    edgeCounter=edgeCounter+1;
    % sum(userCoverage,3)% FOR DEBUGGING!!!
    if min(sum(userCoverage,3))>0
        disp('ALL USERS COVERED! STOP!')
        break;
    end
end
if min(sum(userCoverage,3))==0
    disp('FAILED TO COVER ALL USERS!!!')
end
figure(1)
clf
hold on
% stackedCoverages=sum(userCoverage,3);
% imagesc(stackedCoverages)
for i=1:n
    for j=1:np
        if selectedEdges(i,j)>0
            line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'Color','k','LineWidth',4.5)
        end
    end
end
s = scatter(x,y,40,'red','filled');
s.MarkerEdgeColor = 'k';
s.LineWidth = 6;

s = scatter(xp,yp,40,'blue','filled');
s.MarkerEdgeColor = 'b';
s.LineWidth = 6;
s.Marker="^";

figure(2)
clf
stackedCoverages=sum(userCoverage,3);
imagesc(stackedCoverages)