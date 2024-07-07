function [matching_sol,rho,objVal]=MIP_2to1_recalc_fcn(n,np,x,y,xp,yp,omega,beta,d)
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

% omega=0.001;
f=[d_serial'*omega;zeros(n,1);zeros(np,1);1*beta];
%f=[zeros(n*n,1);zeros(n,1);zeros(n,1);1];
intcon=1:(n*np)+(n)+(np);

% A((n)+(np)+(n*np)+(n*np)+(n*np)+(n*np)+n+np+(n*np*n)+(n*np*np),(n*np)+(n)+(np)+1)=0;
A((n)+(np)+(n*np)+(n*np)+(n*np)+(n*np)+n+np,(n*np)+(n)+(np)+1)=0;
B((n)+(np)+(n*np)+(n*np)+(n*np)+(n*np)+n+np,1)=0;

Aeq((n)+(np),(n*np)+(n)+(np)+1)=0;
Beq((n)+(np),1)=0;

%For const 1
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(i,idx)=1;
    end
    B(i,1)=2;
end
%For const 2
offsetC=n;
for j=1:np
    for i=1:n
        idx=(i-1)*np+j;
        A(offsetC+j,idx)=1;
    end
    B(offsetC+j,1)=2;
end

%For const 5
offsetC=n+np;
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        A(offsetC+counter,n*np+i)=1;
        A(offsetC+counter,n*np+n+j)=1;
        B(offsetC+counter,1)=4;
        counter=counter+1;
    end
end

%For  const 3
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        Aeq(i,idx)=-1;
        Beq(i,1)=0;
    end
    Aeq(i,n*np+i)=1;
end

%For const 4
offsetC=n;
for j=1:np
    for i=1:n
        idx=(i-1)*np+j;
        Aeq(offsetC+j,idx)=-1;
        Beq(offsetC+j,1)=0;
    end
    Aeq(offsetC+j,n*np+n+j)=1;
end

%For const 6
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
offsetC=n+np+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=w(i,j);
        A(offsetC+counter,(n*np)+i)=-M;
        A(offsetC+counter,(n*np)+n+j)=-M;
        A(offsetC+counter,(n*np)+(n)+(np)+1)=-1;
        B(offsetC+counter,1)=-2*M;
        counter=counter+1;
    end
end

% Const x in 0,1
offsetC=n+np+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=1;
        B(offsetC+counter,1)=1;
        counter=counter+1;
    end
end
offsetC=n+np+(n*np)+(n*np)+(n*np);
counter=1;
for i=1:n
    for j=1:np
        idx=(i-1)*np+j;
        A(offsetC+counter,idx)=-1;
        B(offsetC+counter,1)=0;
        counter=counter+1;
    end
end

%For const 7
offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np);
for i=1:n
    A(offsetC+i,n*np+i)=-1;
    B(offsetC+i,1)=-1;
end

%For const 8
offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n;
for j=1:np
    A(offsetC+j,n*np+n+j)=-1;
    B(offsetC+j,1)=-1;
end

%For const extra
offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n+np;
A(offsetC+1,n*np+n+np+1)=-1;
B(offsetC+1,1)=0;

%For const 9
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
offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n+np+1;
counter=1;
for i=1:n
    for j=1:np
        for p=1:n
            idx=(i-1)*np+j;
            idx_p=(p-1)*np+j;
            A(offsetC+counter,idx)=w_p(p,j,i,j);
            A(offsetC+counter,idx_p)=M;
            A(offsetC+counter,(n*np)+i)=-M;
            A(offsetC+counter,(n*np)+n+j)=M;
            A(offsetC+counter,(n*np)+n+np+1)=-1;
            B(offsetC+counter,1)=2*M;
            counter=counter+1;
        end
    end
end


%For const 10
offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n+np+1+(n*np*n);
counter=1;
for i=1:n
    for j=1:np
        for q=1:np
            idx=(i-1)*np+j;
            idx_q=(i-1)*np+q;
            A(offsetC+counter,idx)=w_p(i,q,i,j);
            A(offsetC+counter,idx_q)=M;
            A(offsetC+counter,(n*np)+i)=M;
            A(offsetC+counter,(n*np)+n+j)=-M;
            A(offsetC+counter,(n*np)+n+np+1)=-1;
            B(offsetC+counter,1)=2*M;
            counter=counter+1;
        end
    end
end


% %For const 11
% offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n+np+1+(n*np*n)+(n*np*np);
% counter=1;
% for i=1:n
%     for j=1:np
%         idx=(i-1)*np+j;
%         A(offsetC+counter,idx)=w(i,j);
%         A(offsetC+counter,(n*np)+i)=M;
%         A(offsetC+counter,(n*np)+n+j)=-M;
%         A(offsetC+counter,(n*np)+n+np+1)=-1;
%         B(offsetC+counter,1)=M;
%         counter=counter+1;
%     end
% end
% 
% %For const 12
% offsetC=n+np+(n*np)+(n*np)+(n*np)+(n*np)+n+np+1+(n*np*n)+(n*np);
% counter=1;
% for i=1:n
%     for j=1:np
%         for q=1:np
%             idx=(i-1)*np+j;
%             A(offsetC+counter,idx)=w(i,j);
%             A(offsetC+counter,(n*np)+i)=-M;
%             A(offsetC+counter,(n*np)+n+j)=M;
%             A(offsetC+counter,(n*np)+n+np+1)=-1;
%             B(offsetC+counter,1)=M;
%             counter=counter+1;
%         end
%     end
% end


options = optimoptions('intlinprog');
options.RelativeGapTolerance = 0.00000001;
% options.IntegerTolerance = 0.0000001;
% options.Display="none";
[sol,fval,exitflag,output]=intlinprog(f,intcon,A,B,Aeq,Beq,[],[],[],options);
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
solution

% solution=round(reshape(sol(1:n*np),[n,np]))
scatter(x,y)
scatter(xp,yp)
for i=1:n
    % if i==4
    %     disp('!!!')
    % end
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