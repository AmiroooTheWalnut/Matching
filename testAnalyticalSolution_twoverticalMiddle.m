clc
clear

% Here the analytical solutions for the special scenario with 3 pairs of
% shops and gyms are investigated. The analytical solution is obtained by
% solving a 4 eq 4 var system that ends up with a quadratic form (!). The
% zero search is used to get results but the analytical seems to have
% issues. The constant of the fraction of longest edge of min distance
% matching to the longest edge of min pen matching is 0.34.

t=0.8;
a=((4*t)-(12*(t^2)))/3;
b=(8/3)*(t^3);
r1=(-a+sqrt(a^2-4*b))/2;
r2=(-a-sqrt(a^2-4*b))/2;
z1=sqrt(r1);
z2=sqrt(r2);

zVals=[];
for tVal=0.1:0.01:10

    myfun = @(x,c) (4*(((c/2)-sqrt((x^2)-((x^4)/(4*c^2))))^2))+((x^4)/(2*c^2))-(x^2); % function
    c=tVal;
    fun = @(x) myfun(x,c);
    x0 = 0.2; % initial point
    z = fzero(fun,x0);
    zVals(1,size(zVals,2)+1)=z;

end
tVal=0.1:0.01:10;
figure(6)
clf
plot(tVal,abs(zVals))
abs(zVals(1,size(zVals,2)))/tVal(1,size(zVals,2))