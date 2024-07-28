clc
clear
rng(1)
numTests=2;
n=10;
np=10;

distsShops=readmatrix('shopsNodesDistances_Tucson_Full_sampleLarge.csv');
distsSchools=readmatrix('schoolsNodesDistances_Tucson_Full_sampleLarge.csv');


shopIndices(1,size(distsShops,1))=0;
schoolIndices(1,size(distsSchools,1))=0;

for sh=1:size(distsShops,1)
    minVal=10000;
    minIndex=-1;
    isZeroDistFound=0;
    for i=1:size(distsShops,2)
        if distsShops(sh,i)==0
            isZeroDistFound=1;
            isFound=0;
            for m=1:size(shopIndices,2)
                if i==shopIndices(1,m)
                    isFound=1;
                end
            end
            if isFound==0
                shopIndices(1,sh)=i;
                break;
            end
        elseif minVal>distsShops(sh,i)
            minVal=distsShops(sh,i);
            minIndex=i;
        end
    end
    if isZeroDistFound==0
        shopIndices(1,sh)=minIndex;
    end
end

for sch=1:size(distsSchools,1)
    minVal=10000;
    minIndex=-1;
    isZeroDistFound=0;
    for i=1:size(distsSchools,2)
        if distsSchools(sch,i)==0
            isFound=0;
            for m=1:size(schoolIndices,2)
                if i==schoolIndices(1,m)
                    isFound=1;
                end
            end
            if isFound==0
                schoolIndices(1,sch)=i;
                break;
            end
        elseif minVal>distsSchools(sch,i)
            minVal=distsSchools(sch,i);
            minIndex=i;
        end
    end
    if isZeroDistFound==0
        schoolIndices(1,sch)=minIndex;
    end
end

d(n,np)=0;
for sh=1:size(shopIndices,2)
    for sch=1:size(distsSchools,1)
        d(sh,sch)=distsSchools(sch,shopIndices(1,sh));
    end
end
for sch=1:size(schoolIndices,2)
    for sh=1:size(distsShops,1)
        d(sh,sch)=distsShops(sh,schoolIndices(1,sch));
    end
end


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
    for omegaValIndex=1:numOmegas
        disp(strcat("Omega value: ",num2str(omegaVals(1,omegaValIndex))," Test ",num2str(testIndex)))
        [~,rho_1to1,objVal_1to1]=MIP_1to1_fcn(n,np,x,y,xp,yp,omegaVals(1,omegaValIndex),1,d);
        [~,rho_2to1,objVal_2to1]=MIP_2to1_CH_recalc_fcn(n,np,x,y,xp,yp,omegaVals(1,omegaValIndex),1,d);
        all_rho_1to1(omegaValIndex,testIndex)=rho_1to1;
        all_rho_2to1(omegaValIndex,testIndex)=rho_2to1;
        all_obj_1to1(omegaValIndex,testIndex)=objVal_1to1;
        all_obj_2to1(omegaValIndex,testIndex)=objVal_2to1;
    end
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
title("Rho values recalc tucson")
savefig('Rho_values_CH_tucson_recalc.fig')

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
title("Objective fcn values tucson recalc")
savefig('Objective_fcn_values_CH_tucson_recalc.fig')

figure(4)
clf
hold on
bar(omegaVals,[min(all_rho_1to1,[],2),min(all_rho_2to1,[],2)])
legend({"1-1 matching","2-1 matching"},'Location','northwest')
xlabel("Omega value")
ylabel("Minimum rho recalc")
savefig('Minimum_rho_value_over_CH_tucson_recalc.fig')

figure(5)
clf
hold on
bar(omegaVals,[max(all_rho_1to1,[],2),max(all_rho_2to1,[],2)])
legend({"1-1 matching","2-1 matching"},'Location','northwest')
xlabel("Omega value")
ylabel("Maximum rho recalc")
savefig('Maximum_rho_value_over_CH_tucson_recalc.fig')

save(strcat('compared_2_1_CH_tucson_recalc','.mat'))