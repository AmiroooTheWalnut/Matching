clc
clear

b=-2000;
c=0;
ai=6;
figure(1)
clf
hold on
sequence(1,1)=ai;
counter=2;
ezplot(strcat('(abs(x-(',num2str(b),')))/(abs(x-(',num2str(c),')))'),[-5,110])
for i=1:40
    % if i==10
    %     disp('DEBUG!!!')
    % end
    d=(2*((c^2)-(b*ai))/(2*c-b-ai))-ai;
    h1=ezplot(strcat('(abs(x-(',num2str(c),')))/(abs(x-(',num2str(ai),')))'),[-5,110]);
    set(h1,'LineStyle','--')
    h2=ezplot(strcat('(abs(x-(',num2str(c),')))/(abs(x-(',num2str(d),')))'),[-5,110]);
    set(h2,'LineStyle','--')
    scatter((ai+d)/2,((ai+d)/2-c)/((ai+d)/2-ai),'filled')
    xlim([-5,250])
    ylim([-1,20])
    ai=d;
    sequence(1,counter)=ai;
    counter=counter+1;
end
