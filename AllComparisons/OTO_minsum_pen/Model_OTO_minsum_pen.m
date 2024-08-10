function [matching_sol,rho,objVal,w,w_s,w_g,d]=Model_OTO_minsum_pen(n,np,x,y,xp,yp,omega,beta,d)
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
% f=[d_serial'*omega;1*(1-omega)];
f=[w_serial'*1;0];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:(n*np);

A((n*np)+(n*np)+(n*np),(n*np)+1)=0;
B((n*np)+(n*np)+(n*np),1)=0;

Aeq((n)+(np),(n*np)+1)=0;
Beq((n)+(np),1)=0;

%For const 1
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        Aeq(i,idx)=1;
    end
    Beq(i,1)=1;
end
%For const 2
offsetC=n;
for j=1:np
    for i=1:n
        idx=(i-1)*n+j;
        Aeq(offsetC+j,idx)=1;
    end
    Beq(offsetC+j,1)=1;
end

%For const 3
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
offsetC=0;
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*n+j;
        A(offsetC+counter,idx)=w(i,j);
        A(offsetC+counter,(n*np)+1)=-1;
        counter=counter+1;
    end
end

% Const x in 0,1
offsetC=(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*n+j;
        A(offsetC+counter,idx)=1;
        B(offsetC+counter,1)=1;
        counter=counter+1;
    end
end
offsetC=(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*n+j;
        A(offsetC+counter,idx)=-1;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end
options = optimoptions('intlinprog');
options.Display="none";
[sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,[],[],[],options);
if exitflag~=1
    disp('SOLUTION NOT FOUND!!!')
end
% figure(1)
% clf
% hold on

solution(n,n)=0;
for i=1:n
    for j=1:n
        id=(i-1)*n+j;
        solution(i,j)=round(sol(id));
    end
end

% scatter(x,y)
% scatter(xp,yp)
% for i=1:n
%     sSol=find(solution(i,:)==1);
%     for m=1:size(sSol,2)
%         text(x(1,i),y(1,i)+(m-1)*0.01,strcat('s',num2str(i),": ",num2str(w_s(i,sSol(1,m)),'%.2f')))
%     end
% 
%     gSol=find(solution(:,i)==1);
%     for m=1:size(gSol,1)
%         text(xp(1,i),yp(1,i)+(m-1)*0.01,strcat('g',num2str(i),": ",num2str(w_g(gSol(m,1),i),'%.2f')))
%     end
% end
% for i=1:n
%     for j=1:np
%         if solution(i,j)==1
%             line([x(1,i),xp(1,j)],[y(1,i),yp(1,j)])
%         end
%     end
% end

matching_sol=solution;
rho=sol(n*np+1,1);
objVal=fval;
disp(strcat("1-1 obj val: ",num2str(fval)," rho: ",num2str(rho)))