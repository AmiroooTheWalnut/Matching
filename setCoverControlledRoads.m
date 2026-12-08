clc
clear

figure1=figure(1);
rng(10)%2, 6, 7, 9
n=4;
np=4;
x=[0.1,0.1,0.9,0.5];
y=[0.6,0.2,0.2,0.8];
xp=[0.9,0.1,0.9,0.5];
yp=[0.6,0.1,0.1,0.95];
% x=rand(1,n);
% y=rand(1,n);
% xp=rand(1,np);
% yp=rand(1,np);
figure(7)
clf
hold on
for i=1:size(x,2)
    text(x(1,i)+0.01,y(1,i)+0.01,num2str(i))
    text(xp(1,i)+0.01,yp(1,i)+0.01,num2str(i))
end
roadPointsXStartEnd=[0.1,0.5,0.5,0.1,0.5,0.9,0.5,0.5,0.5;0.5,0.5,0.1,0.1,0.9,0.9,0.9,0.5,0.5];
roadPointsYStartEnd=[0.6,0.6,0.42,0.2,0.42,0.2,0.6,0.6,0.8;0.6,0.42,0.2,0.1,0.2,0.1,0.6,0.8,0.95];
scatter(x,y,40,[1,0,0],'filled');
s = scatter(xp,yp,40,[0,1,0],'filled');
s.Marker="^";
lineDists(1,size(roadPointsXStartEnd,2))=0;
for i=1:size(roadPointsXStartEnd,2)
    meanX=(roadPointsXStartEnd(1,i)+roadPointsXStartEnd(2,i))/2;
    meanY=(roadPointsYStartEnd(1,i)+roadPointsYStartEnd(2,i))/2;
    text(meanX,meanY,num2str(i))
    % line([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i)],[roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)])
    lineDists(1,i)=pdist([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i);roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)]');
end
distsRoad=cell(4,4);
distsRoad{1,1}=[1,7];
distsRoad{1,2}=[1,2,3,4];
distsRoad{1,3}=[1,2,5,6];
distsRoad{1,4}=[1,8,9];
distsRoad{2,1}=[3,2,1];
distsRoad{2,2}=[4];
distsRoad{2,3}=[3,5,6];
distsRoad{2,4}=[3,2,8,9];
distsRoad{3,1}=[5,2,1];
distsRoad{3,2}=[5,3,4];
distsRoad{3,3}=[6];
distsRoad{3,4}=[5,2,8,9];
distsRoad{4,1}=[8,1];
distsRoad{4,2}=[8,2,3,4];
distsRoad{4,3}=[8,2,5,6];
distsRoad{4,4}=[9];
c = jet(4);
for i=1:size(roadPointsXStartEnd,2)
    for alpha=0:0.02:1
        if alpha~=0 && alpha~=1
            midX=roadPointsXStartEnd(1,i)*(1-alpha)+roadPointsXStartEnd(2,i)*(alpha);
            midY=roadPointsYStartEnd(1,i)*(1-alpha)+roadPointsYStartEnd(2,i)*(alpha);
            % scatter(midX,midY)
            if i==1
                distR1=lineDists(1,1)*(alpha);
                distR2=lineDists(1,1)*(1-alpha)+lineDists(1,2)+lineDists(1,3);
                distR3=lineDists(1,1)*(1-alpha)+lineDists(1,2)+lineDists(1,5);
                distR4=lineDists(1,1)*(1-alpha)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,1)*(alpha)+lineDists(1,7);
                distG2=lineDists(1,1)*(1-alpha)+lineDists(1,2)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,1)*(1-alpha)+lineDists(1,2)+lineDists(1,5)+lineDists(1,6);
                distG4=lineDists(1,1)*(1-alpha)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==2
                distR1=lineDists(1,2)*(alpha)+lineDists(1,1);
                % distR1=sqrt((midX-x(1,1))^2+(midY-y(1,1))^2);
                distR2=lineDists(1,2)*(1-alpha)+lineDists(1,3);
                distR3=lineDists(1,2)*(1-alpha)+lineDists(1,5);
                distR4=lineDists(1,2)*(alpha)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,2)*(alpha)+lineDists(1,7);
                % distG1=sqrt((midX-xp(1,1))^2+(midY-yp(1,1))^2);
                distG2=lineDists(1,2)*(1-alpha)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,2)*(1-alpha)+lineDists(1,5)+lineDists(1,6);
                distG4=lineDists(1,2)*(alpha)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==3
                distR1=lineDists(1,3)*(alpha)+lineDists(1,2)+lineDists(1,1);
                distR2=lineDists(1,3)*(1-alpha);
                distR3=lineDists(1,3)*(alpha)+lineDists(1,5);
                distR4=lineDists(1,3)*(alpha)+lineDists(1,2)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,3)*(alpha)+lineDists(1,2)+lineDists(1,7);
                distG2=lineDists(1,3)*(1-alpha)+lineDists(1,4);
                distG3=lineDists(1,3)*(alpha)+lineDists(1,5)+lineDists(1,6);
                distG4=lineDists(1,3)*(alpha)+lineDists(1,2)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==4
                distR1=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,2)+lineDists(1,1);
                distR2=lineDists(1,4)*(alpha);
                distR3=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,5);
                distR4=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,2)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,2)+lineDists(1,7);
                distG2=lineDists(1,4)*(1-alpha);
                distG3=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,5)+lineDists(1,6);
                distG4=lineDists(1,4)*(alpha)+lineDists(1,3)+lineDists(1,2)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==5
                distR1=lineDists(1,5)*(alpha)+lineDists(1,2)+lineDists(1,1);
                distR2=lineDists(1,5)*(alpha)+lineDists(1,3);
                distR3=lineDists(1,5)*(1-alpha);
                distR4=lineDists(1,5)*(alpha)+lineDists(1,2)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,5)*(alpha)+lineDists(1,2)+lineDists(1,7);
                distG2=lineDists(1,5)*(alpha)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,5)*(1-alpha)+lineDists(1,6);
                distG4=lineDists(1,5)*(alpha)+lineDists(1,2)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==6
                distR1=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,2)+lineDists(1,1);
                distR2=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,3);
                distR3=lineDists(1,6)*(alpha);
                distR4=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,2)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,2)+lineDists(1,7);
                distG2=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,6)*(1-alpha);
                distG4=lineDists(1,6)*(alpha)+lineDists(1,5)+lineDists(1,2)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==7
                distR1=lineDists(1,7)*(alpha)+lineDists(1,1);
                distR2=lineDists(1,7)*(alpha)+lineDists(1,2)+lineDists(1,3);
                distR3=lineDists(1,7)*(alpha)+lineDists(1,2)+lineDists(1,5);
                distR4=lineDists(1,7)*(alpha)+lineDists(1,8);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,7)*(1-alpha);
                distG2=lineDists(1,7)*(alpha)+lineDists(1,2)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,7)*(alpha)+lineDists(1,2)+lineDists(1,5);
                distG4=lineDists(1,7)*(alpha)+lineDists(1,8)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==8
                distR1=lineDists(1,8)*(alpha)+lineDists(1,1);
                distR2=lineDists(1,8)*(alpha)+lineDists(1,2)+lineDists(1,3);
                distR3=lineDists(1,8)*(alpha)+lineDists(1,2)+lineDists(1,5);
                distR4=lineDists(1,8)*(1-alpha);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,8)*(alpha)+lineDists(1,7);
                distG2=lineDists(1,8)*(alpha)+lineDists(1,2)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,8)*(alpha)+lineDists(1,2)+lineDists(1,5);
                distG4=lineDists(1,8)*(1-alpha)+lineDists(1,9);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            elseif i==9
                distR1=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,1);
                distR2=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,2)+lineDists(1,3);
                distR3=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,2)+lineDists(1,5);
                distR4=lineDists(1,9)*(alpha);
                [V,I]=min([distR1,distR2,distR3,distR4]);
                minDistRed=V;
                minDistRedIndex=I;
                distG1=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,7);
                distG2=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,2)+lineDists(1,3)+lineDists(1,4);
                distG3=lineDists(1,9)*(alpha)+lineDists(1,8)+lineDists(1,2)+lineDists(1,5);
                distG4=lineDists(1,9)*(1-alpha);
                [V,I]=min([distG1,distG2,distG3,distG4]);
                minDistGreen=V;
                minDistGreenIndex=I;
                pen11=max([distR1/minDistRed,distG1/minDistGreen]);
                pen22=max([distR2/minDistRed,distG2/minDistGreen]);
                pen33=max([distR3/minDistRed,distG3/minDistGreen]);
                pen44=max([distR4/minDistRed,distG4/minDistGreen]);
                [V,I]=min([pen11,pen22,pen33,pen44]);
                assignedPair=I;
                penFinal=V;
            end
            scatter(midX,midY,30,c(assignedPair,:))
        end
    end
    if i==1 || i==7
        line([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i)],[roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)],'Color',c(1,:))
    elseif i==4
        line([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i)],[roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)],'Color',c(2,:))
    elseif i==6
        line([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i)],[roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)],'Color',c(3,:))
    elseif i==9
        line([roadPointsXStartEnd(1,i),roadPointsXStartEnd(2,i)],[roadPointsYStartEnd(1,i),roadPointsYStartEnd(2,i)],'Color',c(4,:))
    end
end


% n=size(x,2);
% np=size(xp,2);
[X,Y] = meshgrid(0:0.005:1,0:0.005:1);
origDir=cd("AllComparisons/");
sol=[1 0 0 0;0 0 1 0;0 1 0 0;0 0 0 1];
[pen1,assignment1]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp,1,2,3);
sol=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];
[pen2,assignment2]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp,4,5,6);
cd(origDir);