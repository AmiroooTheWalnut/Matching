clc
clear
rng(1)
numTests=1000;
n=10;
np=10;
all_rho(1,numTests)=0;
for testIndex=1:numTests
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    disp(strcat(" Test ",num2str(testIndex)))
    [~,rho_1to1,objVal_1to1]=Model_OTO_minsum_dist(n,np,x,y,xp,yp,0.001,0,[]);
    all_rho(1,testIndex)=rho_1to1;
end
save('OTO_minsum_dist.mat')