function [x,y,xp,yp]=generateSpecialExampleVertical(yOffset)
if nargin < 1
  yOffset = 0.1;
end
eps=-0.00;
eps_far=0.0001;
offsetVal=sqrt(0.8*yOffset-((yOffset/2)^2));
offset=0.4-offsetVal;
x=[0.1-eps_far,0.5+offset+eps,0.5-offset-eps];
y=[0.5,0.5-(yOffset/2),0.5-(yOffset/2)];
xp=[0.9+eps_far,0.5+offset+eps,0.5-offset-eps];
yp=[0.5,0.5+(yOffset/2),0.5+(yOffset/2)];
end