function [x,y,xp,yp]=generateSimpleExampleCircular()
n=10;
np=10;
radius=0.7;
x=[];
y=[];
for angle=0:360/n:360
    x(1,size(x,2)+1)=radius*cos(angle)+rand(1,1)*0.01;
    y(1,size(y,2)+1)=radius*sin(angle)+rand(1,1)*0.01;
end
xp=[];
yp=[];
for angle=5:360/np:365
    xp(1,size(xp,2)+1)=radius*cos(angle)+rand(1,1)*0.01;
    yp(1,size(yp,2)+1)=radius*sin(angle)+rand(1,1)*0.01;
end
x(1,size(x,2)+1)=0.2;
y(1,size(y,2)+1)=0.9;
xp(1,size(xp,2)+1)=0.8;
yp(1,size(yp,2)+1)=0.1;
x(1,size(x,2)+1)=0.1;
y(1,size(y,2)+1)=0.9;
xp(1,size(xp,2)+1)=0.9;
yp(1,size(yp,2)+1)=0.1;
end