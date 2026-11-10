clc
clear
rng(21)
forceTesting=true;
if isfile('TTO_9M_minmax_pen.mat') && forceTesting==false
    n=9;
    np=9;
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    [sol,rho_1to1,objVal_1to1]=Model_TTO_9M_minmax_pen(n,np,x,y,xp,yp,0.001,0);
    [X,Y] = meshgrid(0:0.006:1,0:0.006:1);
    h=voronoi([x,xp],[y,yp]);
    daspect([1,1,1])
    % baseFolder=cd('..');
    solMixed=sol{1,1}+sol{1,2};
    noWeak(size(solMixed,1),size(solMixed,2))=0;
    weakOnly(size(solMixed,1),size(solMixed,2))=0;
    for m=1:size(noWeak,1)
        for n=1:size(noWeak,2)
            if solMixed(m,n)==2
                noWeak(m,n)=1;
            elseif solMixed(m,n)==1
                weakOnly(m,n)=1;
            end
        end
    end
    altSol_ij=sol{1,1};
    altSol_ji=sol{1,2};
    altSol_ij=altSol_ij-noWeak;
    altSol_ji=altSol_ji-noWeak;
    for m=1:size(noWeak,1)
        for n=1:size(noWeak,2)
            if altSol_ij(m,n)<0
                altSol_ij(m,n)=0;
            end
            if altSol_ji(m,n)<0
                altSol_ji(m,n)=0;
            end
        end
    end
    dummy=[];
    [userPenOpportStrong,assignmentStrong]=userPenaltyMinPen(X,Y,noWeak,x,y,xp,yp,dummy);
    [userPenOpportWeak,assignmentWeak]=userPenaltyMinPen(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
    userPenOpport=max(max(min(userPenOpportStrong,userPenOpportWeak)));
    % [penVDStrong,assignmentVD]=userPenaltyVD(X,Y,noWeak,x,y,xp,yp,dummy);
    % [penVDWeak,assignmentVD]=userPenaltyVD(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
    % userPenVD=max(max(min(userPenOpportStrong,userPenOpportWeak)));
    disp('!!!')
else
    numTests=1000;
    n=10;
    np=10;
    all_rho(1,numTests)=0;
    all_opport(1,numTests)=0;
    all_penVDNotOptimized(1,numTests)=0;
    noWeakRaw(n,np)=0;
    weakOnlyRaw(n,np)=0;
    for testIndex=1:numTests
        x=rand(1,n);
        y=rand(1,n);
        xp=rand(1,np);
        yp=rand(1,np);
        disp(strcat(" Test ",num2str(testIndex)))
        [sol,rho_9,objVal_1to1]=Model_TTO_9M_minmax_pen(n,np,x,y,xp,yp,0.001,0);
        all_rho(1,testIndex)=rho_9;
        [X,Y] = meshgrid(0:0.03:1,0:0.03:1);
        solMixed=sol{1,1}+sol{1,2};
        noWeak=noWeakRaw;
        weakOnly=weakOnlyRaw;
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
        [userPenOpportStrong,assignmentStrong]=userPenaltyMinPen(X,Y,noWeak,x,y,xp,yp,dummy);
        [userPenOpportWeak,assignmentWeak]=userPenaltyMinPen(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
        if min(min(userPenOpportWeak))==-inf
            userPenOpport=max(max(userPenOpportStrong));
        else
            userPenOpport=max(max(min(userPenOpportStrong,userPenOpportWeak)));
        end
        if userPenOpport==-inf
            disp('DEBUG!!! -inf userPenOpport')
        end
        % userPenOpport=max(max(min(userPenOpportStrong,userPenOpportWeak)));
        [penVDStrong,assignmentVD]=userPenaltyVD(X,Y,noWeak,x,y,xp,yp,dummy);
        [penVDWeak,assignmentVD]=userPenaltyVD(X,Y,altSol_ij,x,y,xp,yp,altSol_ji);
        % userPenVD=max(max(min(penVDStrong,penVDWeak)));
        if min(min(penVDWeak))==-inf
            userPenVD=max(max((penVDStrong)));
        else
            userPenVD=max(max(min(penVDStrong,penVDWeak)));
        end
        if userPenVD==-inf
            disp('DEBUG!!! -inf userPenVD')
        end
        all_opport(1,testIndex)=userPenOpport;
        all_penVDNotOptimized(1,testIndex)=userPenVD;
    end
    save('TTO_9M_minmax_pen.mat')
end