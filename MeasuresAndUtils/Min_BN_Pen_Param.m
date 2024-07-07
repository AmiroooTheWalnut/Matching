function [M exitflag3] = Min_BN_Pen_Param(AX,AY, BX, BY, r )
 %r is the max penalty we are willing to suffer
    % we assume that we call this function after we are given r,  already know the smallest
% bottleneck penelty. So r> rho( )



%Here we assume that r is given. To start, a gym/store is satisfied only if
%connected to a vertex which is at most r away.
%This function could use the matrix W of witnesses, and guarentee that each
%witness is servred by an edge of the matching.

%At the moment, this matrix is empty

global exitflag3;
global MaxPenV
global WP;
global Ap ;
global Bp ;

nPnts =size(AX,1);
M=1:nPnts;


nPnts=size(AX,1);
nE=size(AX,1)^2 ; % number of edges
w= 1:nE   ; % zeros(1, nE);

for i=1:nPnts
    dA(i)=NN( AX(i),AY(i), BX,BY  );
    dB(i)=NN( BX(i),BY(i), AX,AY );
end

MT1=zeros(nPnts ,nE); %e_{i,j} is in index 4*(i-1)+j
MT2=zeros(nPnts , nE);
k=0;


for i=1:nPnts
    for j=1:nPnts
        k=  nPnts*(i-1)  + j ;% The number of edge (A_i, B_j)
        d=  ((AX(i)-BX(j))^2+ (AY(i)-BY(j))^2  )^0.5 ;
        if d  *  max(1/dA(i) , 1/dB(j) ) <=r
            MT1( i, k ) = 1 ; %edges from A .Allow edges only if \leq r
            MT2( j, k ) = 1 ; %edges from B
        end
    end
end

if (min(max(MT2,[],2))==0 ) || ( min(max(MT1,[],2))==0 )
    exitflag3=-12 % NO matching exists
    return
end


%At the momment, we dont use witess points beside the vertices themselves.


%W4=zeros(2,0)
figure(9) ; clf; make_labels;hold on

WP=zeros(5,2); for k=1:5 WP(k,:)= k*[0.1, 0.1 ] ;end

figure(5); clf
make_labels;
hold on ;
text(0.1,0.1, sprintf("r:%4.2f, MaxPen=%4.3f ",r,MaxPenV), ...
    'BackgroundColor'  ,'white', 'color','red', ...
    'FontSize',28 );

 LBmat=zeros( size(WP,1) , nE)

for k=1:size(WP,1) %This loop assumes that the number of witness points >0
    dA=NN(WP(k,2),WP(k,1), AX,AY);
    dB=NN(WP(k,2),WP(k,1), BX,BY);

    for i=1:nPnts
        for j=1:nPnts

            %line([Ap(i,2), Bp(permut1(i)  ,2)], [Ap(i,1),Bp(permut1 (i),1)],         [0.5,0.5], 'LineStyle', '--','LineWidth',3,'Marker', ">" );
            %   line([Ap(i,2), Bp(permut1(i)  ,2)], [Ap(i,1),Bp(permut1 (i),1)],         [0.5,0.5], 'LineStyle', '--','LineWidth',3  );
            %
            if  (norm( WP(k,:)- Ap(i,:))<=r * dA) && (norm( WP(k,:)- Bp(j,:))<=r * dB )
                line([Ap(i,2), Bp(j  ,2)], [Ap(i,1),Bp(j , 1)],        [0.5,0.5], 'Color','blue',  'LineStyle', '-','LineWidth',1,'Marker', ">" );
                LBmat(k, nPnts*(i-1) +j  )=-1;
            else
                line([Ap(i,2), Bp(j  ,2)], [Ap(i,1),Bp(j , 1)],        [0.5,0.5], 'Color','red', 'LineStyle', '-','LineWidth',1,'Marker', ">" );

            end
        end
    end
end

b2=zeros(1, size(WP,1));

MT3=[MT1;MT2];

f=ones(1,nE)
intcon=1: nE ;
b=ones(2*nPnts ,1 );

lb=zeros(1,nE);
ub=ones(1,nE);


Meq=ones(1,nE);
beq = nPnts;

[x, fval, exitflag3] = intlinprog(f,intcon,[] , [], MT3 , b ,  lb,ub)
%f, x, intcon, b, beq, lb, and ub are vectors, and A and Aeq are matrices.
%From manual: x = intlinprog(f,intcon,A,b,Aeq,beq,lb,ub,x0)optimizes using an initial feasible point x0. Set lb = [] and ub = [] if no bounds exist.
% min  ( x f ) s.t.
% x(intcon) are integers
% A⋅x≤b
% Aeq⋅x=beq
% lb≤x≤ub.

if exitflag3~=1
    return
end

for i=1:nPnts
    for j=1:nPnts
        if   x( nPnts*(i-1)+j,1  )  ==1
            M(i)=j;
        end
    end
end

%M=permut
end
