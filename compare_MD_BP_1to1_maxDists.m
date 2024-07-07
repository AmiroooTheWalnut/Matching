clc
clear

rng(4)

numTests=100;
allVals=[];

n=30;
np=30;

for t=1:numTests
x=rand(1,n);
y=rand(1,n);
xp=rand(1,np);
yp=rand(1,np);

[solution,rho_1to1,objVal_1to1,w,w_s,w_g,d]=MIP_1to1_fcn(n,np,x,y,xp,yp,1,0);
d_MD=max(max(d.*solution));

omega=0.0001;
[solution2,rho_1to1,objVal_1to1,w,w_s,w_g,d]=MIP_1to1_fcn(n,np,x,y,xp,yp,omega);
d_BP_MD=max(max(d.*solution2));

val=d_MD/d_BP_MD;
allVals(1,size(allVals,2)+1)=val;

disp('sum dist: Only min dist')
sum(sum(d.*solution))

disp('sum dist: BN pen, min dist')
sum(sum(d.*solution2))

if val>1
    figure(1)
    clf
    xlim([0,1])
    ylim([0,1])
    daspect([1 1 1])
    title('Only min dist')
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
        sSol=find(solution2(i,:)==1);
        for m=1:size(sSol,2)
            text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
        end

        gSol=find(solution2(:,i)==1);
        for m=1:size(gSol,1)
            text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
        end
    end
    [~,I]=max(w.*solution2,[],'all');
    bnC=ceil(I/n);
    bnR=mod(I,n);
    if bnR==0
        bnR=n;
    end
    for i=1:n
        for j=1:np
            if solution2(i,j)==1
                if i==bnR && j==bnC
                    line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[1,0,0])
                else
                    line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color',[0,0,1])
                end
            end
        end
    end
    disp('!!!')
end
end

figure(7)
clf
plot(allVals)
