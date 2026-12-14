function plotConnCompGeo_v2(v)
% Pass a single struct element, e.g.: plotConnCompGeo(variants_v2(1))
degStep   = v.dx;
indices   = v.keptIndices;
binVector = v.bins;

origLonMin = -98;  origLonMax = -77.5;
origLatMin = 17.5; origLatMax = 31;

newLonMax = origLonMin + ceil((origLonMax - origLonMin)/degStep)*degStep;
newLatMax = origLatMin + ceil((origLatMax - origLatMin)/degStep)*degStep;

lonBin = origLonMin:degStep:newLonMax;
latBin = origLatMin:degStep:newLatMax;

numGridRows = length(latBin) - 1;
numGridCols = length(lonBin) - 1;
numSquares  = numGridCols * numGridRows;

% Map each active square's component ID to a category:
% 0 = Inactive/Land, 1 = Open/Transient, 2 = Closed Only, 3 = Closed Absorbing
catPerComp = ones(numel(v.binSizes), 1);
catPerComp(logical(v.indicateClosedOnly))   = 2;
catPerComp(logical(v.indicateClosedAbsorbing)) = 3;

rebuilt_cat = zeros(numSquares, 1);
rebuilt_cat(indices) = catPerComp(binVector);

% Build polygons
numbers     = 1:numSquares;
spatialRows = ceil(numbers / numGridCols);
spatialCols = numbers - (spatialRows - 1) * numGridCols;

leftX   = lonBin(spatialCols);
rightX  = lonBin(spatialCols + 1);
bottomY = latBin(spatialRows);
topY    = latBin(spatialRows + 1);

lonMat = [leftX(:), leftX(:), rightX(:), rightX(:), leftX(:)];
latMat = [bottomY(:), topY(:), topY(:), bottomY(:), bottomY(:)];
pgon   = geopolyshape(num2cell(latMat, 2), num2cell(lonMat, 2));

% Plot
geoaxes; hold on;
gt = table(pgon, rebuilt_cat, VariableNames=["Shape", "Category"]);
geoplot(gt, ColorVariable="Category", FaceAlpha=0.4);

% Row 1 (0): Light gray (Inactive) | Row 2 (1): Blue (Open)
% Row 3 (2): Orange (Closed Only)  | Row 4 (3): Red (Closed Absorbing)
colormap([0.85 0.85 0.85;
          0.20 0.55 0.85;
          0.95 0.65 0.10;
          0.85 0.15 0.15]);
clim([-0.5, 3.5]);

cb = colorbar;
cb.Ticks = 0:3;
cb.TickLabels = {'Inactive', 'Open', 'Closed Only', 'Closed Absorbing'};
title(v.name, 'Interpreter', 'none');
end