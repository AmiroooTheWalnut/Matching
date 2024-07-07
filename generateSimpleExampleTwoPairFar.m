function [x,y,xp,yp]=generateSimpleExampleTwoPairFar()
x=0.1:0.1:0.9;
y=zeros([1,size(x,2)])+0.5;
xp=0.11:0.1:0.91;
yp=zeros([1,size(x,2)])+0.5;
x(1,size(x,2)+1)=0.2;
y(1,size(y,2)+1)=0.9;
xp(1,size(xp,2)+1)=0.8;
yp(1,size(yp,2)+1)=0.1;
x(1,size(x,2)+1)=0.1;
y(1,size(y,2)+1)=0.9;
xp(1,size(xp,2)+1)=0.9;
yp(1,size(yp,2)+1)=0.1;
end