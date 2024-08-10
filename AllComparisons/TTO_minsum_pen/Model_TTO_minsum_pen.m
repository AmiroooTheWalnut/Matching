function [matching_sol,rho,objVal]=Model_TTO_minsum_pen(n,np,x,y,xp,yp,omega,beta,d)
M=10000;
if isempty(d)==1
    d(n,np)=0;
    d_serial(n*np)=0;
    for i=1:n
        for j=1:np
            d(i,j)=pdist([[x(1,i),y(1,i)];[xp(1,j),yp(1,j)]]);
            id=(i-1)*np+j;
            d_serial(id)=d(i,j);
        end
    end
else
    d_serial(n*np)=0;
    for i=1:n
        for j=1:np
            id=(i-1)*np+j;
            d_serial(id)=d(i,j);
        end
    end
end

w(n,np)=0;
w_serial(n*np)=0;
for i=1:n
    for j=1:np
        w(i,j)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
        w_g(i,j)=d(i,j)/(min(d(:,j)));
        w_s(i,j)=d(i,j)/(min(d(i,:)));
    end
end
for i=1:n
    for j=1:np
        w_serial(id)=w(i,j);
    end
end

f=[w_serial'*1;zeros(n,1);zeros(np,1);0];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:(n*np)+(n)+(np);

% A((n*np)+(n*np)+(n*np)+(n*np)+n+n+np+np,(n*np)+(n)+(np)+1)=0;
A((n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np),(n*np)+(n)+(np)+1)=0;
B((n*np)+(n*np),1)=0;

Aeq((n)+(np),(n*np)+(n)+(np)+1)=0;
Beq((n)+(np),1)=0;

%For const 1
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        Aeq(i,idx)=1;
        Aeq(i,n*np+i)=-1;
    end
    Beq(i,1)=1;
end
%For const 2
offsetCEQ=n;
for j=1:np
    for i=1:n
        idx=(i-1)*np+j;
        Aeq(offsetCEQ+j,idx)=1;
        Aeq(offsetCEQ+j,n*np+n+j)=-1;
    end
    Beq(offsetCEQ+j,1)=1;
end

%For const 3
offsetC=0;
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        A(offsetC+counter,n*np+i)=1;
        A(offsetC+counter,n*np+n+j)=1;
        B(offsetC+counter,1)=2;
        counter=counter+1;
    end
end

%For const 4
w(n,np)=0;
% dp=d;
% for i=1:n
%     dp(i,i)=100;
% end
for i=1:n
    for j=1:np
        w(i,j)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
        w_g(i,j)=d(i,j)/(min(d(:,j)));
        w_s(i,j)=d(i,j)/(min(d(i,:)));
    end
end
offsetC=(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=w(i,j);
        A(offsetC+counter,(n*np)+(n)+(np)+1)=-1;
        A(offsetC+counter,(n*np)+i)=-M;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

%For const 5
offsetC=(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=w(i,j);
        A(offsetC+counter,(n*np)+(n)+(np)+1)=-1;
        A(offsetC+counter,(n*np)+j)=-M;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

%For const 6
w_p(n,np,n,np)=0;
for p=1:n
    for q=1:np
        % if p==2 && q==1
        %     disp("!!")
        % end
        for i=1:n
            for j=1:np
                % if i==1 && j==20 && p==1 && q==20
                %     disp("!!")
                % end
                d_p=d;
                d_p(p,q)=100;
                % d_r=d(i,:);
                % d_c=d(:,j);
                % d_r(:,q)=[];
                % d_c(p,:)=[];
                % w_p(i,j,p,q)=max(d_p(i,j)/(min(d_r)),d_p(i,j)/(min(d_c)));
                if p==i && q==j
                    w_p(i,j,p,q)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
                else
                    w_p(i,j,p,q)=max(d_p(i,j)/(min(d_p(i,:))),d_p(i,j)/(min(d_p(:,j))));
                end
                % disp('!!!!!!!!')
            end
        end
        % if p==1 && q==16
        %     disp("!!")
        % end
        % if sum(sum(w_p(:,:,p,q)-w))~=0
        %     disp("!!")
        % end
    end
end
offsetC=(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        for p=1:n
            idx=(i-1)*np+j;
            idx_p=(p-1)*np+j;
            A(offsetC+counter,idx)=w_p(i,j,p,j);
            A(offsetC+counter,idx_p)=M;
            A(offsetC+counter,(n*np)+n+j)=M;
            A(offsetC+counter,(n*np)+n+np+1)=-1;
            B(offsetC+counter,1)=2*M;
            counter=counter+1;
        end
    end
end

%For const 7
w_p(n,np,n,np)=0;
for p=1:n
    for q=1:np
        % if p==2 && q==1
        %     disp("!!")
        % end
        for i=1:n
            for j=1:np
                % if i==1 && j==20 && p==1 && q==20
                %     disp("!!")
                % end
                d_p=d;
                d_p(p,q)=100;
                % d_r=d(i,:);
                % d_c=d(:,j);
                % d_r(:,q)=[];
                % d_c(p,:)=[];
                % w_p(i,j,p,q)=max(d_p(i,j)/(min(d_r)),d_p(i,j)/(min(d_c)));
                if p==i && q==j
                    w_p(i,j,p,q)=max(d(i,j)/(min(d(i,:))),d(i,j)/(min(d(:,j))));
                else
                    w_p(i,j,p,q)=max(d_p(i,j)/(min(d_p(i,:))),d_p(i,j)/(min(d_p(:,j))));
                end
                % disp('!!!!!!!!')
            end
        end
        % if p==1 && q==16
        %     disp("!!")
        % end
        % if sum(sum(w_p(:,:,p,q)-w))~=0
        %     disp("!!")
        % end
    end
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n);
counter=1;
for i=1:n
    for j=1:np
        for q=1:np
            idx=(i-1)*np+j;
            idx_q=(i-1)*np+q;
            A(offsetC+counter,idx)=w_p(i,j,i,q);
            A(offsetC+counter,idx_q)=M;
            A(offsetC+counter,(n*np)+i)=M;
            A(offsetC+counter,(n*np)+n+np+1)=-1;
            B(offsetC+counter,1)=2*M;
            counter=counter+1;
        end
    end
end

% Const x in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        B(offsetC+counter,1)=1;
        counter=counter+1;
    end
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=-1;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

% Const CH in 0,1
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np);
for i=1:n
    A(offsetC+i,n*np+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n;
for i=1:np
    A(offsetC+i,n*np+n+i)=1;
    B(offsetC+i,1)=1;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n+np;
for i=1:n
    A(offsetC+i,n*np+i)=-1;
    B(offsetC+i,1)=0;
end
offsetC=(n*np)+(n*np)+(n*np)+(n*np*n)+(n*np*np)+(n*np)+(n*np)+n+np+n;
for i=1:np
    A(offsetC+i,n*np+n+i)=-1;
    B(offsetC+i,1)=0;
end

ub=ones(1,n*np+n+np)+0.1;
lb=zeros(1,n*np+n+np)-0.1;
ub(1,size(ub,2)+1)=inf;
lb(1,size(lb,2)+1)=0;

options = optimoptions('intlinprog');
options.Display="none";
[sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,lb,ub,[],options);
if exitflag~=1
    disp('SOLUTION NOT FOUND!!!')
end
figure(2)
clf
hold on

solution(n,np)=0;
for i=1:n
    for j=1:np
        id=(i-1)*np+j;
        solution(i,j)=round(sol(id));
    end
end

% solution=round(reshape(sol(1:n*np),[n,np]));
scatter(x,y)
scatter(xp,yp)
for i=1:n
    sSol=find(solution(i,:)==1);
    for m=1:size(sSol,2)
        text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
    end
end
for i=1:np
    gSol=find(solution(:,i)==1);
    for m=1:size(gSol,1)
        text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
    end
end
for i=1:n
    for j=1:np
        if solution(i,j)==1
            line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)])
        end
    end
end

matching_sol=solution;
rho=sol(n*np+n+np+1,1);
objVal=fval;
disp(strcat("2-1 obj val: ",num2str(fval)," rho: ",num2str(rho)))