clc
clear
rng(1)
numTests=100;
n=8;
np=8;
omegaVals=[0.001];
numOmegas=size(omegaVals,2);
all_rho_1to1(numOmegas,numTests)=0;
all_obj_1to1(numOmegas,numTests)=0;
all_rho_2to1(numOmegas,numTests)=0;
all_obj_2to1(numOmegas,numTests)=0;
for testIndex=1:numTests
    x=rand(1,n);
    y=rand(1,n);
    xp=rand(1,np);
    yp=rand(1,np);
    figure(10)
    clf
    hold on
    scatter(x,y)
    scatter(xp,yp)
    for omegaValIndex=1:numOmegas
        disp(strcat("Omega value: ",num2str(omegaVals(1,omegaValIndex))," Test ",num2str(testIndex)))
        [~,rho_1to1,objVal_1to1]=MIP_1to1_fcn(n,np,x,y,xp,yp,omegaVals(1,omegaValIndex),1,[]);
        [~,rho_2to1,objVal_2to1]=MIP_2to1_recalc_fcn(n,np,x,y,xp,yp,omegaVals(1,omegaValIndex),1,[]);
        all_rho_1to1(omegaValIndex,testIndex)=rho_1to1;
        all_rho_2to1(omegaValIndex,testIndex)=rho_2to1;
        all_obj_1to1(omegaValIndex,testIndex)=objVal_1to1;
        all_obj_2to1(omegaValIndex,testIndex)=objVal_2to1;
    end
    disp('experiment number:')
    disp(testIndex)
end
styles={"o","+","*",".","x"};
figure(2)
clf
hold on
legendCell=cell(1,size(omegaVals,2)*2);
for omegaValIndex=1:numOmegas
    plot(all_rho_1to1(omegaValIndex,:),'Marker',styles{1,omegaValIndex},'Color',[0,0,1,omegaValIndex/numOmegas],'MarkerSize',20);
    legendCell{1,omegaValIndex}=strcat("Omega ",num2str(omegaVals(1,omegaValIndex))," 1-1 matching");
end
for omegaValIndex=1:numOmegas
    plot(all_rho_2to1(omegaValIndex,:),'Marker',styles{1,omegaValIndex},'Color',[1,0,0,omegaValIndex/numOmegas],'MarkerSize',20);
    legendCell{1,numOmegas+omegaValIndex}=strcat("Omega ",num2str(omegaVals(1,omegaValIndex))," 2-1 matching");
end
legend(legendCell)
title("Rho values recalc random experiments")
savefig(strcat('Rho_values_recalc_random_experiments_n_',num2str(n),'.fig'))

figure(3)
clf
hold on
legendCell=cell(1,size(omegaVals,2)*2);
for omegaValIndex=1:numOmegas
    plot(all_obj_1to1(omegaValIndex,:),'Marker',styles{1,omegaValIndex},'Color',[0,0,1,omegaValIndex/numOmegas],'MarkerSize',20);
    legendCell{1,omegaValIndex}=strcat("Omega ",num2str(omegaVals(1,omegaValIndex))," 1-1 matching");
end
for omegaValIndex=1:numOmegas
    plot(all_obj_2to1(omegaValIndex,:),'Marker',styles{1,omegaValIndex},'Color',[1,0,0,omegaValIndex/numOmegas],'MarkerSize',20);
    legendCell{1,numOmegas+omegaValIndex}=strcat("Omega ",num2str(omegaVals(1,omegaValIndex))," 2-1 matching");
end
legend(legendCell)
title("Objective fcn values recalc random experiments")
savefig(strcat('Objective_fcn_values_recalc_random_experiments_n_',num2str(n),'.fig'))

figure(4)
clf
hold on
bar(omegaVals,[min(all_rho_1to1,[],2),min(all_rho_2to1,[],2)])
legend({"1-1 matching","2-1 matching"},'Location','northwest')
xlabel("Omega value")
ylabel("Minimum rho")
title("Minimum rho value recalc over random experiments")
savefig(strcat('Minimum_rho_value_recalc_over_random_experiments_n_',num2str(n),'.fig'))

figure(5)
clf
hold on
bar(omegaVals,[max(all_rho_1to1,[],2),max(all_rho_2to1,[],2)])
legend({"1-1 matching","2-1 matching"},'Location','northwest')
xlabel("Omega value")
ylabel("Maximum rho")
title("Maximum rho value recalc over random experiments")
savefig(strcat('Maximum_rho_value_recalc_over_random_experiments_n_',num2str(n),'.fig'))

save(strcat('compared_2_1_random_recalc_',num2str(numTests),'.mat'))