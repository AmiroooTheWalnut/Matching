clc
clear

distsShops=readmatrix('shopsNodesDistances_Tucson_20.csv');
distsSchools=readmatrix('schoolsNodesDistances_Tucson_20.csv');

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



schoolIndices(1,2)=61;%exception!!!
schoolIndices(1,14)=467;%exception!!!
schoolIndices(1,17)=469;%exception!!!
schoolIndices(1,19)=496;%exception!!!


n=sh;
np=sch;
d_serial_ij(n*np)=0;

d(sh,sch)=0;
for i=1:sh
    for j=1:sch
        d(i,j)=distsSchools(j,shopIndices(1,i));
        id=(i-1)*sch+j;
        d_serial_ij(id)=d(i,j);
    end
end

f=[d_serial_ij'*0.001;d_serial_ij'*0.001;zeros(n,1);zeros(n,1);zeros(n,1);zeros(np,1);zeros(np,1);zeros(np,1);1];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:((n*np)+(np*n)+n+n+n+np+np+np);

% A((n*np)+(n*np)+(n*np)+(n*np)+n+n+np+np,(n*np)+(n)+(np)+1)=0;
A((n*np)+(n*np)+(n*np)+(n*np),(n*np)+(n*np)+n+n+n+np+np+np+1)=0;
B((n*np)+(n*np)+(n*np)+(n*np),1)=0;

Aeq(n+np+n+np+n+np,(n*np)+(n*np)+n+n+n+np+np+np+1)=0;
Beq(n+np+n+np+n+np,1)=0;

%For const 1
for j=1:np
    for i=1:n
        idx=(i-1)*np+j;
        Aeq(j,idx)=1;
    end
    Beq(j,1)=1;
end

%For const 2
offsetCEQ=np;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        Aeq(offsetCEQ+i,idx)=1;
    end
    Beq(offsetCEQ+i,1)=1;
end

%For const 3
offsetCEQ=np+n;
for i=1:n
    idx=(n*np)+(n*np)+i;
    Aeq(offsetCEQ+i,idx)=1;
    idx=(n*np)+(n*np)+n+i;
    Aeq(offsetCEQ+i,idx)=1;
    idx=(n*np)+(n*np)+n+n+i;
    Aeq(offsetCEQ+i,idx)=1;
    Beq(offsetCEQ+i,1)=1;
end

%For const 4
offsetCEQ=np+n+n;
for j=1:np
    idx=(n*np)+(n*np)+n+n+n+j;
    Aeq(offsetCEQ+j,idx)=1;
    idx=(n*np)+(n*np)+n+n+n+np+j;
    Aeq(offsetCEQ+j,idx)=1;
    idx=(n*np)+(n*np)+n+n+n+np+np+j;
    Aeq(offsetCEQ+j,idx)=1;
    Beq(offsetCEQ+j,1)=1;
end

%For const 5
offsetCEQ=np+n+n+np;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        Aeq(offsetCEQ+i,idx)=1;
    end
    idx=(n*np)+(n*np)+i;
    Aeq(offsetCEQ+i,idx)=-2;
    idx=(n*np)+(n*np)+n+i;
    Aeq(offsetCEQ+i,idx)=-1;
    Beq(offsetCEQ+i,1)=0;
end

%For const 6
offsetCEQ=np+n+n+np+n;
for j=1:np
    for i=1:n
        idx=(n*np)+(i-1)*np+j;
        Aeq(offsetCEQ+j,idx)=1;
    end
    idx=(n*np)+(n*np)+n+n+n+j;
    Aeq(offsetCEQ+j,idx)=-2;
    idx=(n*np)+(n*np)+n+n+n+np+j;
    Aeq(offsetCEQ+j,idx)=-1;
    Beq(offsetCEQ+j,1)=0;
end

%For const 7
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(counter,idx)=1;
        idx=(n*np)+(n*np)+n+i;
        A(counter,idx)=1;
        idx=(n*np)+(n*np)+n+n+n+np+np+j;
        A(counter,idx)=1;
        B(counter,1)=2;
        counter=counter+1;
    end
end

%For const 8
offsetCIEQ=(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+n+n+i;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+n+n+n+np+j;
        A(offsetCIEQ+counter,idx)=1;
        B(offsetCIEQ+counter,1)=2;
        counter=counter+1;
    end
end

%For const 9
w(n,np)=0;
for i=1:n
    for j=1:np
        w(i,j)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
        w_g(i,j)=d(i,j)/(min(d(:,j)));
        w_s(i,j)=d(i,j)/(min(d(i,:)));
    end
end
offsetCIEQ=(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=w_s(i,j);
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+n+np+np+np+1)=-1;
        counter=counter+1;
    end
end

%For const 10
offsetCIEQ=(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=w_g(i,j);
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+n+np+np+np+1)=-1;
        counter=counter+1;
    end
end


%For const 11
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+i;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+n+n+n+j;
        A(offsetCIEQ+counter,idx)=1;
        B(offsetCIEQ+counter,1)=2;
        counter=counter+1;
    end
end

%For const 12
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+i;
        A(offsetCIEQ+counter,idx)=1;
        idx=(n*np)+(n*np)+n+n+n+j;
        A(offsetCIEQ+counter,idx)=1;
        B(offsetCIEQ+counter,1)=2;
        counter=counter+1;
    end
end

%For const 13
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx_i=(i-1)*np+j;
        idx_j=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx_i)=1;
        A(offsetCIEQ+counter,idx_j)=-1;
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+i)=-1;
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+n+np+np+j)=-1;
        B(offsetCIEQ+counter,1)=0;
        counter=counter+1;
    end
end



% Const in_ij in 0,1
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np);
% offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=1;
        B(offsetCIEQ+counter,1)=1;
        counter=counter+1;
    end
end
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np);
% offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np) +(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=-1;
        B(offsetCIEQ+counter,1)=0;
        counter=counter+1;
    end
end

% Const in_ji in 0,1
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np);
% offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=1;
        B(offsetCIEQ+counter,1)=1;
        counter=counter+1;
    end
end
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np);
% offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=-1;
        B(offsetCIEQ+counter,1)=0;
        counter=counter+1;
    end
end

% Const CH_i in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np);
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np);
for i=1:n
    A(offsetC+i,n*np+n*np+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n;
for i=1:n
    A(offsetC+i,n*np+n*np+i)=-1;
    B(offsetC+i,1)=0;
end

% Const CH_j in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+i)=-1;
    B(offsetC+i,1)=0;
end


% Const A_i in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np;
for i=1:n
    A(offsetC+i,n*np+n*np+n+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n;
for i=1:n
    A(offsetC+i,n*np+n*np+n+i)=-1;
    B(offsetC+i,1)=0;
end

% Const A_j in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+np+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+np+i)=-1;
    B(offsetC+i,1)=0;
end

% Const F_i in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np;
for i=1:n
    A(offsetC+i,n*np+n*np+n+n+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n;
for i=1:n
    A(offsetC+i,n*np+n*np+n+n+i)=-1;
    B(offsetC+i,1)=0;
end

% Const F_j in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+np+np+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n +np;
% offsetC=(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n +np;
for i=1:np
    A(offsetC+i,n*np+n*np+n+n+n+np+np+i)=-1;
    B(offsetC+i,1)=0;
end



% ub=ones(1,n*np+n+np)+0.1;
% lb=zeros(1,n*np+n+np)-0.1;
% ub(1,size(ub,2)+1)=inf;
% lb(1,size(lb,2)+1)=0;

options = optimoptions('intlinprog');
% options.Display="none";
% [sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,lb,ub,[],options);
[sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,[],[],[],options);
if exitflag~=1
    disp('SOLUTION NOT FOUND!!!')
end
% figure(2)
% clf
% hold on

CH_i(1,n)=0;
for i=1:n
    CH_i(1,i)=round(sol(n*np+n*np+i));
end
A_i(1,n)=0;
for i=1:n
    A_i(1,i)=round(sol(n*np+n*np+n+i));
end
F_i(1,n)=0;
for i=1:n
    F_i(1,i)=round(sol(n*np+n*np+n+n+i));
end

CH_j(1,np)=0;
for j=1:np
    CH_j(1,j)=round(sol(n*np+n*np+n+n+n+j));
end
A_j(1,np)=0;
for j=1:np
    A_j(1,j)=round(sol(n*np+n*np+n+n+n+np+j));
end
F_j(1,np)=0;
for j=1:np
    F_j(1,j)=round(sol(n*np+n*np+n+n+n+np+np+j));
end

% sCH=scatter(x(1,find(CH_i==1)),y(1,find(CH_i==1)),'d','filled','MarkerFaceColor',[0 .0 .9]);
% sCH.SizeData = 100;
% gCH=scatter(xp(1,find(CH_j==1)),yp(1,find(CH_j==1)),'d','filled','MarkerFaceColor',[0.9 .0 .0]);
% gCH.SizeData = 100;
% 
% sA=scatter(x(1,find(A_i==1)),y(1,find(A_i==1)),'o','filled','MarkerFaceColor',[0 .0 .9]);
% sA.SizeData = 100;
% gA=scatter(xp(1,find(A_j==1)),yp(1,find(A_j==1)),'o','filled','MarkerFaceColor',[0.9 .0 .0]);
% gA.SizeData = 100;
% 
% sF=scatter(x(1,find(F_i==1)),y(1,find(F_i==1)),'square','filled','MarkerFaceColor',[0 .0 .9]);
% sF.SizeData = 100;
% gF=scatter(xp(1,find(F_j==1)),yp(1,find(F_j==1)),'square','filled','MarkerFaceColor',[0.9 .0 .0]);
% gF.SizeData = 100;

solution_ij(n,np)=0;
for i=1:n
    for j=1:np
        id=(i-1)*np+j;
        solution_ij(i,j)=round(sol(id));
    end
end

% for i=1:n
%     for j=1:np
%         if solution_ij(i,j)==1
%             myDrawArrow(xp(1,j),x(1,i),yp(1,j),y(1,i),[1,0,0],0.02,6,0.5)
%         end
%     end
% end
% 
% for i=1:n
%     sSol=find(solution_ij(i,:)==1);
%     for m=1:size(sSol,2)
%         text(x(1,i),y(1,i)+(m-1)*0.01+0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% end
% for i=1:np
%     gSol=find(solution_ij(:,i)==1);
%     for m=1:size(gSol,1)
%         text(xp(1,i),yp(1,i)+(m-1)*0.01+0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end

solution_ji(n,np)=0;
for i=1:n
    for j=1:np
        id=n*np+(i-1)*np+j;
        solution_ji(i,j)=round(sol(id));
    end
end

% for i=1:n
%     sSol=find(solution_ji(i,:)==1);
%     for m=1:size(sSol,2)
%         text(x(1,i),y(1,i)+(m-1)*0.01+0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% end
% for i=1:np
%     gSol=find(solution_ji(:,i)==1);
%     for m=1:size(gSol,1)
%         text(xp(1,i),yp(1,i)+(m-1)*0.01+0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end
% for i=1:n
%     for j=1:np
%         if solution_ji(i,j)==1
%             myDrawArrow(x(1,i),xp(1,j),y(1,i),yp(1,j),[0,0,1],0.02,2,0.2)
%         end
%     end
% end
% lg = legend([sCH gCH sA gA sF gF],{'Shop Cluster Head','Gym Cluster Head','Shop Adjacent','Gym Adjacent','Shop Far','Gym Far'});

matching_sol={solution_ij,solution_ji};
rho=sol(n*np+n*np+n+n+n+np+np+np+1,1);
objVal=fval;
disp(strcat("2-1 9M obj val: ",num2str(fval)," rho: ",num2str(rho)))

f=figure(1);
f.Position = [100 100 540 420];
clf
hold on

nodeLocations=table2array(readtable('nodeLocations_Tucson_20.csv'));

minLat=min(nodeLocations(:,1));
maxLat=max(nodeLocations(:,1));
minLon=min(nodeLocations(:,2));
maxLon=max(nodeLocations(:,2));

[tucsonRoads,~,alpha]=imread("TucsonOverlay.png");
tucsonRoads=flip(tucsonRoads,1);
alpha=flip(alpha,1);
image(tucsonRoads,'XData',[minLon,maxLon],'YData',[minLat,maxLat],'AlphaData',alpha,'AlphaData',0.4)

solution_ij(n,np)=0;
for i=1:n
    for j=1:np
        id=(i-1)*np+j;
        solution_ij(i,j)=round(sol(id));
    end
end
% solution_ij=solution_ij';

% solution=round(reshape(sol(1:n*np),[n,np]));
% scatter(x,y)
% scatter(xp,yp)

shopXs=nodeLocations(shopIndices,2);
shopYs=nodeLocations(shopIndices,1);
schoolXs=nodeLocations(schoolIndices,2);
schoolYs=nodeLocations(schoolIndices,1);

% for i=1:n
%     sSol=find(solution_ij(i,:)==1);
%     for m=1:size(sSol,2)
%         text(shopXs(i,1),shopYs(i,1)+(m-1)*0.01+0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% end
% for i=1:np
%     gSol=find(solution_ij(:,i)==1);
%     for m=1:size(gSol,1)
%         text(schoolXs(i,1),schoolYs(i,1)+(m-1)*0.01+0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end

solution_ji(n,np)=0;
for i=1:n
    for j=1:np
        id=n*np+(i-1)*np+j;
        solution_ji(i,j)=round(sol(id));
    end
end
% solution_ji=solution_ji';

% solution=round(reshape(sol(1:n*np),[n,np]));
% scatter(x,y)
% scatter(xp,yp)


sol=solution_ij+solution_ji;
sol(sol>1)=1;

clusters(size(sol,1),size(sol,2))=0;
clColumns=sum(sol,1);
clRows=sum(sol,2);
clValue=1;
for i=1:size(sol,1)
    for j=1:size(sol,2)
        if sol(i,j)==1
            if clRows(i,1)==1 && clColumns(1,j)==1
                clusters(i,j)=clValue;
                clValue=clValue+1;
            else
                if clRows(i,1)>1
                    indices=find(sol(i,:)>0);
                    if clusters(i,indices(1,1))==0 && clusters(i,indices(1,2))==0
                        clusters(i,indices(1,1))=clValue;
                        clusters(i,indices(1,2))=clValue;
                        clValue=clValue+1;
                    end
                end
                if clColumns(1,j)>1
                    indices=find(sol(:,j)>0);
                    if clusters(indices(1,1),j)==0 && clusters(indices(2,1),j)==0
                        clusters(indices(1,1),j)=clValue;
                        clusters(indices(2,1),j)=clValue;
                        clValue=clValue+1;
                    end
                end
            end
        end
    end
end

nNetwork=size(distsShops,2);
v(nNetwork)=0;
u(nNetwork)=0;
for i=1:nNetwork
    dA = distsShops(:,i);
    dB = distsSchools(:,i);
    [mdA imdA]=min(dA) ; [mdB imdB] = min(dB);
    
    minDistBInsideCluster=inf;
    for m=1:size(clusters,2)
        if clusters(imdA,m)>0
            if dB(m,1)<minDistBInsideCluster
                minDistBInsideCluster=dB(m,1);
            end
        end
    end

    minDistAInsideCluster=inf;
    for m=1:size(clusters,1)
        if clusters(m,imdB)>0
            if dA(m,1)<minDistAInsideCluster
                minDistAInsideCluster=dA(m,1);
            end
        end
    end

    if max(mdA,minDistBInsideCluster)<max(mdB,minDistAInsideCluster)
        for m=1:size(clusters,2)
            if clusters(imdA,m)>0
                v(i)=clusters(imdA,m);
                % u(i)=max(mdA,minDistBInsideCluster);
                u(i)=minDistBInsideCluster/mdB;
                break;
            end
        end
    else
        for m=1:size(clusters,1)
            if clusters(m,imdB)>0
                v(i)=clusters(m,imdB);
                % u(i)=max(mdB,minDistAInsideCluster);
                u(i)=minDistAInsideCluster/mdA;
                break;
            end
        end
    end
end

q=[u;v]';

% figure(1)
% clf
% hold on
temp=max(q);
x=[];
y=[];
cVals=[];
temp=max(q);
c = hsv(temp(1,2));

for i=1:size(shopXs,1)
    for j=1:size(clusters(i,:),2)
        if clusters(i,j)>0
            idx=clusters(i,j);
            break;
        end
    end
    scatter(shopXs(i,1),shopYs(i,1),'filled','MarkerFaceColor',[1,0,0],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end
for i=1:size(schoolXs,1)
    for j=1:size(clusters(:,i),1)
        if clusters(j,i)>0
            idx=clusters(j,i);
            break;
        end
    end
    scatter(schoolXs(i,1),schoolYs(i,1),'filled','MarkerFaceColor',[0,0,1],'MarkerEdgeColor',c(idx,:),'LineWidth',2)
end

for i=1:n
    for j=1:np
        if solution_ij(i,j)==1
            % line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'LineWidth',10)
            % quiver(xp(1,j), yp(1,j), x(1,i)-xp(1,j), y(1,i)-yp(1,j), 0, 'MaxHeadSize', 0.00001, 'Color', 'r','LineWidth',6);
            myDrawArrow(schoolXs(j,1),shopXs(i,1),schoolYs(j,1),shopYs(i,1),[1,0,0],0.0026,3.5,0.7)
        end
    end
end

% for i=1:n
%     sSol=find(solution_ji(i,:)==1);
%     for m=1:size(sSol,2)
%         text(shopXs(i,1),shopYs(i,1)+(m-1)*0.01+0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% end
% for i=1:np
%     gSol=find(solution_ji(:,i)==1);
%     for m=1:size(gSol,1)
%         text(schoolXs(i,1),schoolYs(i,1)+(m-1)*0.01+0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end
for i=1:n
    for j=1:np
        if solution_ji(i,j)==1
            % line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)],'color','red')
            % quiver(x(1,i), y(1,i), xp(1,j)-x(1,i), yp(1,j)-y(1,i), 0, 'MaxHeadSize', 2, 'Color', 'b','LineWidth',2);
            myDrawArrow(shopXs(i,1),schoolXs(j,1),shopYs(i,1),schoolYs(j,1),[0,0,1],0.0026,1.5,0.7)
        end
    end
end
% lg = legend([sCH gCH sA gA sF gF],{'Shop Cluster Head','Gym Cluster Head','Shop Adjacent','Gym Adjacent','Shop Far','Gym Far'});
title("Tucson DTOM")

ylabel("Latitude")
xlabel("Longitude")

ax = gca;
ax.YGrid = 'on';
ax.FontSize = 12; 
%ax.FontName = 'times';
ax.FontWeight = 'bold';

set(findall(gcf,'-property','FontName'),'FontName','Times New Roman')

daspect([1,1,1])

xlim([-111.061,-110.733])
ylim([32.08,32.3388])

exportgraphics(gcf,'tucson_DTOM.pdf','ContentType','vector')