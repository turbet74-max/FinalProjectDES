function geoPlotStrucByDepth(struc,depthVec,colorVec)
    numberOfDepth = length(depthVec);
    indexMatrix = cell(numberOfDepth, 1);
    depthArray = cell2mat({struc.depth});
    for i = 1:length(depthVec)
        figure(i)
        geoaxes
        hold on
        curIndices = find(depthArray == depthVec(i));
        indexMatrix{i} = curIndices;
    end
    for i = 1:length(depthVec)
        figure(i)
        geoPlotStruc(struc(indexMatrix{i}), colorVec(i))
    end
end
    