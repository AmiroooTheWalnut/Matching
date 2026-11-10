clc
clear
rng(21)
forceTesting=true;
if isfile('TTO_minmax_pen_userOptimized.mat') && forceTesting==false
    n=9;
    np=9;
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    [X,Y] = meshgrid(0:0.03:1,0:0.03:1);
    w_u=userMaxPenVD(X,Y,x,y,xp,yp);
    [sol,rho_1to1,objVal_1to1]=Model_TTO_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,[],w_u);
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
    all_penVDCheck(1,numTests)=0;
    for testIndex=1:numTests
        x=rand(1,n);
        y=rand(1,n);
        xp=rand(1,np);
        yp=rand(1,np);
        disp(strcat(" Test ",num2str(testIndex)))
        [X,Y] = meshgrid(0:0.03:1,0:0.03:1);
        w_u=userMaxPenVD(X,Y,x,y,xp,yp);
        [sol,rho_1to1,objVal_1to1]=Model_TTO_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,[],w_u);
        [penVD,assignmentVD]=userPenaltyVD(X,Y,sol,x,y,xp,yp);
        all_rho(1,testIndex)=rho_1to1;
        all_penVDCheck(1,testIndex)=max(max(penVD));
    end
    save('TTO_minmax_pen_userOptimized.mat')
end