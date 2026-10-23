function [w_u]=userMaxPenVD(X,Y,x,y,xp,yp)
w_u(size(x,2),size(xp,2))=0;
for sh=1:size(x,2)
    for gy=1:size(xp,2)
        highestPen=-1000;
        for i=1:size(X,1)
            for j=1:size(X,2)
                minDistS=inf;
                indexS=-1;
                for s=1:size(x,2)
                    dist=pdist([x(1,s),y(1,s);X(i,j),Y(i,j)]);
                    if dist<minDistS
                        minDistS=dist;
                        indexS=s;
                    end
                end
                minDistG=inf;
                indexG=-1;
                for g=1:size(y,2)
                    dist=pdist([xp(1,g),yp(1,g);X(i,j),Y(i,j)]);
                    if dist<minDistG
                        minDistG=dist;
                        indexG=g;
                    end
                end
                if minDistS<minDistG && indexS==sh
                    if indexS==sh && indexG~=gy
                        distNearestG=pdist([xp(1,indexG),yp(1,indexG);X(i,j),Y(i,j)]);
                        distToG=pdist([xp(1,gy),yp(1,gy);X(i,j),Y(i,j)]);
                        pen=distToG/distNearestG;
                        if pen>highestPen
                            highestPen=pen;
                        end
                        % disp('!')
                    end
                end
                if minDistG<minDistS && indexG==gy
                    if indexS~=sh && indexG==gy
                        distNearestS=pdist([x(1,indexS),y(1,indexS);X(i,j),Y(i,j)]);
                        distToS=pdist([x(1,sh),y(1,sh);X(i,j),Y(i,j)]);
                        pen=distToS/distNearestS;
                        if pen>highestPen
                            highestPen=pen;
                        end
                        % disp('!')
                    end
                end
            end
        end
        w_u(sh,gy)=highestPen;
    end
end
% figure(1)
% clf
% hold on
% scatter(x,y,40,'MarkerFaceColor',[0,0,1]);
% scatter(xp,yp,40,'MarkerFaceColor',[1,0,0]);
% for sh=1:size(x,2)
%     text(x(1,sh),y(1,sh)+0.01,num2str(sh))
% end
% for gy=1:size(xp,2)
%     text(xp(1,gy),yp(1,gy)+0.01,num2str(gy))
% end
% disp('!')