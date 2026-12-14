function maskVector = keptSquares(cellOfStruc, degStep, indexVector)
cellOfStrucReady = cellOfStruc;
origLonMin = -98;
origLonMax = -77.5;
origLatMin = 17.5;
origLatMax = 31;

newLonMin = -98;
newLonMax = newLonMin + ceil((origLonMax-origLonMin)/degStep)*degStep;
newLatMin = 17.5;
newLatMax = newLatMin + ceil((origLatMax - origLatMin)/degStep)*degStep;

lonBin = newLonMin:degStep:newLonMax;
latBin = newLatMin:degStep:newLatMax;

% We have chosen the boundaries such that any reasonable choice of degStep
% (0.1, 0.25, 0.5, 1) will evenly divide the domain.

numGridRows = length(latBin) - 1;
numGridCols = length(lonBin) - 1;
numSquares = numGridRows*numGridCols;

maskVector = zeros(numSquares, 1);
maskVector(indexVector) = 1;
end