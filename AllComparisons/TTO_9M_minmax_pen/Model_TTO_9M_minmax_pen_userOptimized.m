function [matching_sol,rho,objVal]=Model_TTO_9M_minmax_pen_userOptimized(n,np,x,y,xp,yp,omega,beta,w_u)
M=10000;
d(n,np)=0;
d_serial_ij(n*np)=0;
for i=1:n
    for j=1:np
        d(i,j)=pdist([[x(1,i),y(1,i)];[xp(1,j),yp(1,j)]]);
        id=(i-1)*np+j;
        d_serial_ij(id)=d(i,j);
    end
end
% d_serial_ji(n*np)=0;
% for j=1:np
%     for i=1:n
%         id=(j-1)*n+i;
%         d_serial_ji(id)=d(i,j);
%     end
% end

f=[d_serial_ij'*0.001;d_serial_ij'*0.001;zeros(n,1);zeros(n,1);zeros(n,1);zeros(np,1);zeros(np,1);zeros(np,1);1];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:((n*np)+(np*n)+n+n+n+np+np+np);

% A((n*np)+(n*np)+(n*np)+(n*np)+n+n+np+np,(n*np)+(n)+(np)+1)=0;
A((n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np),(n*np)+(n*np)+n+n+n+np+np+np+1)=0;
B((n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np),1)=0;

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
        B(offsetCIEQ+counter,1)=0;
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
        B(offsetCIEQ+counter,1)=0;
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

%For const 14
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n +np +np;
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=w_u(i,j);
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+n+np+np+np+1)=-1;
        B(offsetCIEQ+counter,1)=0;
        counter=counter+1;
    end
end

%For const 15
offsetCIEQ=(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np)+(n*np) +(n*np)+(n*np) +(n*np)+(n*np) +n+n +np+np +n+n +np+np +n+n +np +np+ (n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(n*np)+(i-1)*np+j;
        A(offsetCIEQ+counter,idx)=w_u(i,j);
        A(offsetCIEQ+counter,(n*np)+(n*np)+n+n+n+np+np+np+1)=-1;
        B(offsetCIEQ+counter,1)=0;
        counter=counter+1;
    end
end


% ub=ones(1,n*np+n+np)+0.1;
% lb=zeros(1,n*np+n+np)-0.1;
% ub(1,size(ub,2)+1)=inf;
% lb(1,size(lb,2)+1)=0;

options = optimoptions('intlinprog');
options.Display="none";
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

for i=1:n
    for j=1:np
        if solution_ij(i,j)==1
            myDrawArrow(xp(1,j),x(1,i),yp(1,j),y(1,i),[1,0,0],0.02,6,0.5)
        end
    end
end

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