function plotMask_deg(maskVector, degStep)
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

numGridCols = length(lonBin) - 1;
numSquares = length(maskVector);
geoaxes
hold on
numbers = 1:numSquares;
spatialRows = ceil(numbers/numGridCols);
spatialCols = numbers - (spatialRows - 1)*numGridCols;

leftX = lonBin(spatialCols);
rightX = lonBin(spatialCols + 1);
bottomY = latBin(spatialRows);
topY = latBin(spatialRows + 1);


% Build all polygon vertices as N-by-4 matrices 
lonMat = [leftX(:),   leftX(:), rightX(:), rightX(:), leftX(:)];
latMat = [bottomY(:), topY(:),  topY(:),   bottomY(:), bottomY(:)];
pgon = geopolyshape(num2cell(latMat, 2), num2cell(lonMat, 2));

gt = table(pgon, maskVector(:), VariableNames=["Shape", "Count"]);
geoplot(gt, ColorVariable="Count", FaceAlpha=0.4);
clim([0 1]);
colorbar;
end