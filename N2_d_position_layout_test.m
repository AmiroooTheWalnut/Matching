clc
clear

a=-100;
b=0;
c=6;
figure(1)
clf
hold on
sequence(1,1)=c;
counter=2;
ezplot(strcat('(abs(x-(',num2str(a),')))/(abs(x-(',num2str(b),')))'),[-5,110])
for i=1:40
    d=(2*((b^2)-(a*c))/(2*b-a-c))-c;
    h1=ezplot(strcat('(abs(x-(',num2str(b),')))/(abs(x-(',num2str(c),')))'),[-5,110]);
    set(h1,'LineStyle','--')
    h2=ezplot(strcat('(abs(x-(',num2str(b),')))/(abs(x-(',num2str(d),')))'),[-5,110]);
    set(h2,'LineStyle','--')
    scatter((c+d)/2,((c+d)/2-b)/((c+d)/2-c),'filled')
    xlim([-5,110])
    ylim([-1,20])
    c=d;
    sequence(1,counter)=c;
    counter=counter+1;
end
