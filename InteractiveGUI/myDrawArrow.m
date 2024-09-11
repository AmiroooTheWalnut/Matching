function myDrawArrow(figHandle,x0,x1,y0,y1,color,size,width,angle)
line(figHandle,[x0,x1],[y0,y1],'Color',color,'LineWidth',width)
p=polyshape([0,tan(angle)*size,-tan(angle)*size],[0,-size,-size]);
dx=(x1-x0);
dy=(y1-y0);
alpha=abs(atan(dy/dx))/pi*180;
if dx>0 && dy>0
    finalAngle=90+alpha;
elseif dx<=0 && dy>0
    finalAngle=180+90-alpha;
elseif dx<=0 && dy<=0
    finalAngle=-90+alpha;
else
    finalAngle=90-alpha;
end
p=rotate(p,180+finalAngle,[0,0]);
p=translate(p,x1,y1);
pv=plot(figHandle,p);
pv.FaceAlpha = 1.0;
pv.EdgeAlpha = 0.0;
pv.FaceColor=color;
% disp('!!!')