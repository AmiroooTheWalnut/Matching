clc
clear
rng(21)%MAIN!!! MAKE SURE IT DOESN'T CHANGE. HAS TO BE THE SAME AS NONE OPTIMIZED USERS
% rng(4)
forceTesting=true;
if isfile('OTO_minmax_pen_userOptimized.mat') && forceTesting==false
    n=8;
    np=8;
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    % baseFolder=cd('..');
    [X,Y] = meshgrid(0:0.01:1,0:0.01:1);
    w_u=userMaxPenVD(X,Y,x,y,xp,yp);
    % cd(baseFolder)
    [sol,rho_1to1,objVal_1to1]=Model_OTO_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,[],w_u);
    % baseFolder=cd('..');
    % [pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp);
    [penVD,assignmentVD]=userPenaltyVD(X,Y,sol,x,y,xp,yp);
    % figure(10)
    % image(xRange,yRange,pen, 'Parent', app.UIAxes,'CDataMapping','scaled');
    % figure(5)
    % clf
    % hold on
    % image(X(1,:),Y(:,1)',penVD)
    [solNoOpt,rho_1to1NoOpt,objVal_1to1]=Model_OTO_minmax_pen(n,np,x,y,xp,yp,0.001,0,[]);
    % [X,Y] = meshgrid(0:0.01:1,0:0.01:1);
    % baseFolder=cd('..');
    % [pen,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp);
    [penVDNoOpt,assignmentVDNoOpt]=userPenaltyVD(X,Y,solNoOpt,x,y,xp,yp);
    max(max(penVD))
    max(max(penVDNoOpt))
    disp('!!!')
else
    numTests=1000;
    n=10;
    np=10;
    all_rho(1,numTests)=0;
    all_opportUser(1,numTests)=0;
    all_penVDCheck(1,numTests)=0;
    for testIndex=1:numTests
        x=rand(1,n);
        y=rand(1,n);
        xp=rand(1,np);
        yp=rand(1,np);
        disp(strcat(" Test ",num2str(testIndex)))
        % baseFolder=cd('..');
        [X,Y] = meshgrid(0:0.03:1,0:0.03:1);
        w_u=userMaxPenVD(X,Y,x,y,xp,yp);
        % cd(baseFolder)
        [sol,rho_1to1,objVal_1to1]=Model_OTO_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,[],w_u);
        [userPenOpport,assignment]=userPenaltyMinPen(X,Y,sol,x,y,xp,yp);
        [penVD,assignmentVD]=userPenaltyVD(X,Y,sol,x,y,xp,yp);
        all_opportUser(1,testIndex)=max(max(userPenOpport));
        all_rho(1,testIndex)=rho_1to1;
        all_penVDCheck(1,testIndex)=max(max(penVD));
    end
    save('OTO_minmax_pen_userOptimized.mat')
end