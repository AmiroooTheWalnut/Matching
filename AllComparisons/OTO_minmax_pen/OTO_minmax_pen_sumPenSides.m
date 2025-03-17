clc
clear
rng(1)
if isfile('OTO_minmax_pen_sumPenSides.mat')
    n=10;
    np=10;
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    [sol,rho_1to1,objVal_1to1]=Model_OTO_minmax_pen_sumPenSides(n,np,x,y,xp,yp,0.001,0,[]);
    [X,Y] = meshgrid(0:0.006:1,0:0.006:1);
    baseFolder=cd('..');
    [pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp);
    [penVD,assignmentVD]=userPenaltyVD(X,Y,sol,x,y,xp,yp);
    disp('!!!')
else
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
        [~,rho_1to1,objVal_1to1]=Model_OTO_minmax_pen_sumPenSides(n,np,x,y,xp,yp,0.001,0,[]);
        all_rho(1,testIndex)=rho_1to1;
    end
    save('OTO_minmax_pen_sumPenSides.mat')
end