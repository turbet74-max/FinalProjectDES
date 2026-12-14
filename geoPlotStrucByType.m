function geoPlotStrucByType(struc,typeVec,colorVec)
    numberOfTypes = length(typeVec);
    indexMatrix = cell(numberOfTypes, 1);
    typeArray = cell2mat({struc.type});
    for i = 1:length(typeVec)
        figure(i)
        geoaxes
        hold on
        curIndices = find(typeArray == typeVec(i));
        indexMatrix{i} = curIndices;
    end
    for i = 1:length(typeVec)
        figure(i)
        geoPlotStruc(struc(indexMatrix{i}), colorVec(i))
    end
end
    