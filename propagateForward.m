function outputDensities = propagateForward(indices, transferMatrix, inputDensities, degStep, timeSteps)
% inputDensities is a ROW vector of length ALL squares.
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

numbers = 1:numSquares;
spatialRows = ceil(numbers/numGridCols);
spatialCols = numbers - (spatialRows - 1)*numGridCols;

bottomY = latBin(spatialRows);
topY = latBin(spatialRows + 1);
midY = (bottomY + topY)/2;

areas = cos(midY*pi/180);
normalizedInputDensities = inputDensities .* areas; % Convert to a constant multiple of bin mass
outputTemp = normalizedInputDensities(indices); % Convert to a vector of length keptIndices

for i = 1:timeSteps
    outputTemp = outputTemp*transferMatrix; %Right-multiply by transferMatrix
end
outputDensities = zeros(1, numSquares); %Row vector
outputDensities(indices) = outputTemp;
outputDensities = outputDensities ./ areas; % Re-normalize from constant multiple of bin mass to density.
% The result is a vector of length ALL squares. Ready to plot.
end