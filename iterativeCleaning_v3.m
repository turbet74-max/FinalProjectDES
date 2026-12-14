function [curIndices, output] = iterativeCleaning_v3(transferMatrix)
output = transferMatrix; % This is really a countMatrix
zeroIndices = find(sum(transferMatrix, 2) == 0);
count = length(zeroIndices);
curIndices = 1:size(transferMatrix, 1);
while count ~= 0
    output(:, zeroIndices) = [];
    output(zeroIndices, :) = [];
    curIndices(zeroIndices) = [];
    zeroIndices = find(sum(output, 2) == 0);
    count = length(zeroIndices);
end
end