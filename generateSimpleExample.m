function [x,y,xp,yp]=generateSimpleExample()
x=0.1:0.1:0.9;
y=zeros([1,size(x,2)])+0.5;
xp=0.11:0.1:0.91;
yp=zeros([1,size(x,2)])+0.5;
end