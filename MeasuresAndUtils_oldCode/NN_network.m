function d=   NN_network(shopIndices,schoolIndices, distToShops,distToSchools) %calculating the distance from (x,y) to the nearest nbr at P
if size(shopIndices,2)==1 && size(schoolIndices,2)>1
    d=min(distToSchools(:,shopIndices));
elseif size(schoolIndices,2)==1 && size(shopIndices,2)>1
    d=min(distToShops(:,schoolIndices));
end