function [x,y,xp,yp]=generateSpecialExampleHorizontal(xOffset)
if nargin < 1
  xOffset = 0.1;
end
eps=-0.00;
eps_far=0.01;
q=xOffset+0.0001;
offsetVal=sqrt(0.8*xOffset-((q/2)^2));
offset=0.4-offsetVal;
x=[0.1-eps_far,0.5+offset+eps,0.5-offset-eps];
yOffset=offset+0.0001;
y=[0.5,0.5-yOffset,0.5+yOffset];
xp=[0.9+eps_far,0.5+offset+eps,0.5-offset-eps];
yp=[0.5,0.5+yOffset,0.5-yOffset];
end