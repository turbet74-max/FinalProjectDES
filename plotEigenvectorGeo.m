function plotEigenvectorGeo(indices, eigVector, degStep)
% eigVector is of length KEPT SQUARES. 
% indices is of length KEPT SQUARES. 
% We want to make eigVector of length ALL SQUARES for geographic plotting.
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
numSquares = numGridCols*numGridRows;
rebuilt_eigVector = zeros(numSquares, 1);
rebuilt_eigVector(indices) = eigVector; % The nonzero indices are in the right spot geographically
geoaxes
hold on

numbers = 1:numSquares;
spatialRows = ceil(numbers/numGridCols);
spatialCols = numbers - (spatialRows - 1)*numGridCols;

leftX = lonBin(spatialCols);
rightX = lonBin(spatialCols + 1);
bottomY = latBin(spatialRows);
topY = latBin(spatialRows + 1);

% Build all polygon vertices as N-by-4 matrices (geopolyshape auto-closes rings)
lonMat = [leftX(:),   leftX(:), rightX(:), rightX(:), leftX(:)];
latMat = [bottomY(:), topY(:),  topY(:),   bottomY(:), bottomY(:)];
pgon = geopolyshape(num2cell(latMat, 2), num2cell(lonMat, 2));
% Plot everything at once and let MATLAB's colormap handle the colors
gt = table(pgon, rebuilt_eigVector, VariableNames=["Shape", "Eigenvector"]);
colormap turbo
geoplot(gt, ColorVariable="Eigenvector", FaceAlpha=0.4);
maxPosAbs = max(abs(rebuilt_eigVector(rebuilt_eigVector>0)));
maxNegAbs = max(abs(rebuilt_eigVector(rebuilt_eigVector<0)));
minAbs = min([maxPosAbs; maxNegAbs]);
clim([-minAbs minAbs]);
colorbar;
end