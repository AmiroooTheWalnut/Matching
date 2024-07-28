clc
clear
rng(1)
n=3;

x=rand(1,n);
y=rand(1,n);

dists=pdist([x;y]');
d(n,n)=0;
for i=1:n
    for j=1:n
        d(i,j)=pdist([[x(1,i),y(1,i)];[x(1,j),y(1,j)]]);
    end
end

x((n*n)-n)=0;
y(1,n)=0;
y_p(1,n)=0;

%f=[dists';zeros(n-1,1);zeros(n-1,1);1];
f=[zeros((((n*n)-n)/2),1);zeros(n-1,1);zeros(n-1,1);-1];
intcon=1:(((n*n)-n)/2)+(n-1)+(n-1);

A((n-1)+(n-1)+(((n*n)-n)/2)+(((n*n)-n)/2)+(((n*n)-n)/2),(((n*n)-n)/2)+(n-1)+(n-1)+1)=0;
B((n-1)+(n-1)+(((n*n)-n)/2)+(((n*n)-n)/2)+(((n*n)-n)/2),1)=0;

%For const 1
counter=1;
for i=1:n-1
    r=floor(i/n)+1;
    c=mod(i,n)+1;
    for j=i+1:n
        A(i,counter)=1;
        B(i,1)=2;
        counter=counter+1;
    end
end
%For const 2
offsetC=n-1;
for j=1:n
    offsetR=1;
    for i=1:n-1
        if j>i
            ind=((i-1)*(n))-offsetR+(j);
            offsetR=offsetR+(i+1);
            A(offsetC+(j-1),ind)=1;
            B(offsetC+(j-1),1)=2;
        end
    end
end

offsetC=n-1+n-1;
%For const 5
counter=1;
for i=1:n
    for j=1:n
        if j>i
            A(offsetC+counter,(((n*n)-n)/2)+i)=1;
            A(offsetC+counter,(((n*n)-n)/2)+(n-1)+j-1)=1;
            ind=((i-1)*(n))+j-((i*(i-1))/2)-i;
            A(offsetC+counter,ind)=1;
            B(offsetC+counter)=4;
            counter=counter+1;
        end
    end
end

Aeq((n-1)+(n-1),(((n*n)-n)/2)+(n-1)+(n-1)+1)=0;
Beq((n-1)+(n-1),1)=0;

%For  const 3
counter=1;
for i=1:n-1
    r=floor(i/n)+1;
    c=mod(i,n)+1;
    for j=i+1:n
        Aeq(i,counter)=-1;
        Beq(i,1)=0;
        counter=counter+1;
    end
    Aeq(i,(((n*n)-n)/2)+i)=1;
end

%For const 4
offsetC=n-1;
for j=2:n
    %if j==5
    %    disp('DEBUG')
    %end
    offsetR=1;
    for i=1:n-1
        if j>i
            ind=((i-1)*(n))-offsetR+(j);
            offsetR=offsetR+(i+1);
            Aeq(offsetC+(j-1),ind)=-1;
            Beq(offsetC+(j-1),1)=0;
        end
    end
    Aeq(offsetC+(j-1),(((n*n)-n)/2)+(n-1)+j)=1;
end

%For const 6
w(1,(((n*n)-n)/2))=0;
counter=1;
dp=d;
for i=1:n
    dp(i,i)=inf;
end
for i=1:n
    for j=1:n
        if j>i
            w(1,counter)=dp(i,j)/(min(dp(i,:)));
            counter=counter+1;
        end
    end
end
offsetC=n-1+n-1+(((n*n)-n)/2);
counter=1;
for i=1:n
    for j=1:n
        if j>i
            A(offsetC+counter,counter)=w(counter);
            A(offsetC+counter,(((n*n)-n)/2)+(n-1)+(n-1)+1)=-1;
            counter=counter+1;
        end
    end
end

% Const x in 0,1
offsetC=n-1+n-1+(((n*n)-n)/2)+(((n*n)-n)/2);
for i=1:(((n*n)-n)/2)
    A(offsetC+i,i)=1;
    B(offsetC+i,1)=1;
end

intlinprog(f,intcon,A,B,Aeq,Beq)