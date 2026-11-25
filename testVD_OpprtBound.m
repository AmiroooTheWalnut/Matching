clc
clear
[X,Y] = meshgrid(0:0.5:10,0:0.5:10);
ZVD=X;
ZOpport=(X.*Y)./(X+Y);
ZVDPen=(X+Y)./Y;
ZOpportPen=(((X.*Y)./(X+Y))+Y)./Y;
figure(1)
clf
hold on
surf(X, Y, ZVDPen, 'FaceAlpha', 0.7, 'EdgeColor', 'b');
surf(X, Y, ZOpportPen, 'FaceAlpha', 0.7, 'EdgeColor', 'r');
daspect([1,1,1])