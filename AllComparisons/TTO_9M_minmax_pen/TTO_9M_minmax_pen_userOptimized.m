clc
clear
rng(21)
forceTesting=true;
if isfile('TTO_9M_minmax_pen_userOptimized.mat') && forceTesting==false
    n=9;
    np=9;
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    [X,Y] = meshgrid(0:0.03:1,0:0.03:1);
    w_u=userMaxPenVD(X,Y,x,y,xp,yp);
    [sol,rho_9,objVal_1to1]=Model_TTO_9M_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,w_u);
    % [X,Y] = meshgrid(0:0.006:1,0:0.006:1);
    h=voronoi([x,xp],[y,yp]);
    daspect([1,1,1])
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
        [sol,rho_9,objVal_1to1]=Model_TTO_9M_minmax_pen_userOptimized(n,np,x,y,xp,yp,0.001,0,w_u);
        solMixed=sol{1,1}+sol{1,2};
        noWeak=[];
        weakOnly=[];
        noWeak(size(solMixed,1),size(solMixed,2))=0;
        weakOnly(size(solMixed,1),size(solMixed,2))=0;
        for j=1:size(noWeak,1)
            for k=1:size(noWeak,2)
                if solMixed(j,k)==2
                    noWeak(j,k)=1;
                elseif solMixed(j,k)==1
                    weakOnly(j,k)=1;
                end
            end
        end
        altSol_ij=sol{1,1};
        altSol_ji=sol{1,2};
        altSol_ij=altSol_ij-noWeak;
        altSol_ji=altSol_ji-noWeak;
        for j=1:size(noWeak,1)
            for k=1:size(noWeak,2)
                if altSol_ij(j,k)<0
                    altSol_ij(j,k)=0;
                end
                if altSol_ji(j,k)<0
                    altSol_ji(j,k)=0;
                end
            end
        end
        dummy=[];
        % [userPenOpportStrong,assignmentStrong]=userPenaltyMinPen(X,Y,noWeak,x,y,xp,yp,dummy);
        % [userPenOpportWeak,assignmentWeak]=userPenaltyMinPen(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
        % userPenOpport=max(max(min(userPenOpportStrong,userPenOpportWeak)));
        [penVDStrong,assignmentVDStrong]=userPenaltyVD(X,Y,noWeak,x,y,xp,yp,dummy);
        [penVDWeak,assignmentVDWeak]=userPenaltyVD(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
        if min(min(penVDWeak))==-inf
            userPenVD=max(max(penVDStrong));
        else
            userPenVD=max(max(min(penVDStrong,penVDWeak)));
        end
        
        if userPenVD==-inf
            disp('DEBUG!!! -inf userPenVD')
        end
        all_rho(1,testIndex)=rho_9;
        all_penVDCheck(1,testIndex)=userPenVD;
    end
    save('TTO_9M_minmax_pen_userOptimized.mat')
end