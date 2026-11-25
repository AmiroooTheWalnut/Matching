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

% n=size(x,2);
% np=size(xp,2);
[X,Y] = meshgrid(0:0.005:1,0:0.005:1);
origDir=cd("AllComparisons/");
sol=[1 0 0 0;0 0 1 0;0 1 0 0;0 0 0 1];
[pen1,assignment1]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp,1,2,3);
sol=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];
[pen2,assignment2]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp,4,5,6);
cd(origDir);