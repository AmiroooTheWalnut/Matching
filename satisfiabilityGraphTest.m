clc
clear
rng(1)
nPOIs=6;
penaltyThreshold=2;
x=rand(nPOIs,1);
y=rand(nPOIs,1);

xp=rand(nPOIs,1);
yp=rand(nPOIs,1);

[uX,uY]=meshgrid(0:0.1:1,0:0.1:1);
userEdgeAssignment(nPOIs*nPOIs,size(uX,1)*size(uX,2))=0;
AllEdges(nPOIs,nPOIs)=0;
for i=1:size(uX,1)
    for j=1:size(uX,2)
        minDistG=inf;
        for k=1:size(x,2)
            distVal=pdist([uX(i,j),uY(i,j);x(k,1),y(k,1)]);
            if minDistG>distVal
                minDistG=distVal;
            end
        end
        minDistS=inf;
        for k=1:size(xp,2)
            distVal=pdist([uX(i,j),uY(i,j);xp(k,1),yp(k,1)]);
            if minDistS>distVal
                minDistS=distVal;
            end
        end
        isEdgeFound=0;
        for m=1:size(AllEdges,1)
            for n=1:size(AllEdges,2)
                if AllEdges(m,n)==1
                    distValG=pdist([uX(i,j),uY(i,j);x(m,1),y(m,1)]);
                    distValS=pdist([uX(i,j),uY(i,j);xp(n,1),yp(n,1)]);
                    penG=distValG/minDistG;
                    penS=distValS/minDistS;
                    penEdge=max([penG,penS]);
                    disp('penEdge')
                    disp(penEdge)
                    if penEdge>1
                        disp('debugggging1')
                    end
                    if penEdge<penaltyThreshold
                        userEdgeAssignment(((m-1)*nPOIs)+n,(i-1)*size(uX,1)+j)=1;
                        isEdgeFound=1;
                        break;
                    end
                end
            end
            if isEdgeFound==1
                break;
            end
        end
        isEdgeFound=0;
        for m=1:size(AllEdges,1)
            for n=1:size(AllEdges,2)
                if AllEdges(m,n)==0
                    distValG=pdist([uX(i,j),uY(i,j);x(m,1),y(m,1)]);
                    distValS=pdist([uX(i,j),uY(i,j);xp(n,1),yp(n,1)]);
                    penG=distValG/minDistG;
                    penS=distValS/minDistS;
                    penEdge=max([penG,penS]);
                    disp('penEdge1')
                    disp(penEdge)
                    if penEdge>1
                        disp('debugggging0')
                    end
                    if penEdge<penaltyThreshold
                        userEdgeAssignment(((m-1)*nPOIs)+n,(i-1)*size(uX,1)+j)=1;
                        AllEdges(m,n)=1;
                        isEdgeFound=1;
                        break;
                    end
                end
            end
            if isEdgeFound==1
                break;
            end
        end
    end
end