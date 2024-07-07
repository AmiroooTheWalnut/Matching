clc
clear
rng(1)

% n=30;
% np=30;
% x=rand(1,n);
% y=rand(1,n);
% xp=rand(1,np);
% yp=rand(1,np);
% [x,y,xp,yp]=generateSimpleExample();
% [x,y,xp,yp]=generateSimpleExampleTwoPairFar();
% [x,y,xp,yp]=generateSimpleExampleCircular();
[x,y,xp,yp]=generateSpecialExample();
n=size(x,2);
np=size(xp,2);

[solution,rho_1to1,objVal_1to1,w,w_s,w_g,d]=MIP_1to1_fcn(n,np,x,y,xp,yp,0);
d_BP=max(max(d.*solution));

figure(1)
clf
xlim([0,1])
ylim([0,1])
daspect([1 1 1])
title('Only BN pen')
hold on

% solution=round(reshape(sol(1:n*np),[n,np]))
scatter(x,y)
scatter(xp,yp)
for i=1:n
    sSol=find(solution(i,:)==1);
    for m=1:size(sSol,2)
        text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
    end
    
    gSol=find(solution(:,i)==1);
    for m=1:size(gSol,1)
        text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
    end
end
[~,I]=max(w.*solution,[],'all');
bnC=ceil(I/n);
bnR=mod(I,n);
if bnR==0
    bnR=n;
end
for i=1:n
    for j=1:np
        if solution(i,j)==1
            if i==bnR && j==bnC
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[1,0,0])
            else
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[0,0,1])
            end
        end
    end
end


omega=0.0001;
[solution,rho_1to1,objVal_1to1,w,w_s,w_g,d]=MIP_1to1_fcn(n,np,x,y,xp,yp,omega);
d_BP_MD=max(max(d.*solution));

figure(2)
clf
xlim([0,1])
ylim([0,1])
daspect([1 1 1])
title('BN pen, min dist')
hold on

% solution=round(reshape(sol(1:n*np),[n,np]))
scatter(x,y)
scatter(xp,yp)
for i=1:n
    sSol=find(solution(i,:)==1);
    for m=1:size(sSol,2)
        text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
    end
    
    gSol=find(solution(:,i)==1);
    for m=1:size(gSol,1)
        text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
    end
end
[~,I]=max(w.*solution,[],'all');
bnC=ceil(I/n);
bnR=mod(I,n);
if bnR==0
    bnR=n;
end
for i=1:n
    for j=1:np
        if solution(i,j)==1
            if i==bnR && j==bnC
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[1,0,0])
            else
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[0,0,1])
            end
        end
    end
end

% clearvars -except x y xp yp n np omega bnR bnC

[solution,rho_1to1,objVal_1to1,w,w_s,w_g,d]=MIP_1to1_fcn(n,np,x,y,xp,yp,1,0);
d_MD=max(max(d.*solution));

figure(3)
clf
xlim([0,1])
ylim([0,1])
daspect([1 1 1])
title('Only min dist')
hold on

scatter(x,y)
scatter(xp,yp)
for i=1:n
    sSol=find(solution(i,:)==1);
    for m=1:size(sSol,2)
        text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
    end
    
    gSol=find(solution(:,i)==1);
    for m=1:size(gSol,1)
        text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
    end
end
[~,I]=max(w.*solution,[],'all');
bnCD=ceil(I/n);
bnRD=mod(I,n);
if bnRD==0
    bnRD=n;
end
for i=1:n
    for j=1:np
        if solution(i,j)==1
            if i==bnRD && j==bnCD
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[1,0,0])
            else
                line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[0,0,1])
            end
        end
    end
end

disp('d_MD/d_BP_MD')
d_MD/d_BP_MD

% x(:,bnR)=[];
% y(:,bnR)=[];
% xp(:,bnC)=[];
% yp(:,bnC)=[];
% n=n-1;
% np=np-1;
% 
% clearvars -except x y xp yp n np omega bnR bnC
% 
% [solution,rho_1to1,objVal_1to1,w,w_s,w_g]=MIP_1to1_fcn(n,np,x,y,xp,yp,omega);
% 
% figure(4)
% clf
% title('BN pen, min dist after removing worst edge from last BN pen, min dist')
% hold on
% 
% scatter(x,y)
% scatter(xp,yp)
% for i=1:n
%     sSol=find(solution(i,:)==1);
%     for m=1:size(sSol,2)
%         text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% 
%     gSol=find(solution(:,i)==1);
%     for m=1:size(gSol,1)
%         text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end
% [~,I]=max(w.*solution,[],'all');
% bnC=ceil(I/n);
% bnR=mod(I,n);
% if bnR==0
%     bnR=n;
% end
% for i=1:n
%     for j=1:np
%         if solution(i,j)==1
%             if i==bnR && j==bnC
%                 line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[1,0,0])
%             else
%                 line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[0,0,1])
%             end
%         end
%     end
% end