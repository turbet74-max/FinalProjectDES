% This code finds the initial distribution for the LA coast simulation.
% 1-degree
% Row 11 to 13
% Col 5 to 9
origLonMin = -98;
origLonMax = -77.5;
origLatMin = 17.5;
origLatMax = 31;

degStep = 1;

newLonMin = -98;
newLonMax = newLonMin + ceil((origLonMax-origLonMin)/degStep)*degStep;
newLatMin = 17.5;
newLatMax = newLatMin + ceil((origLatMax - origLatMin)/degStep)*degStep;

lonBin = newLonMin:degStep:newLonMax;
latBin = newLatMin:degStep:newLatMax;

numGridRows = length(latBin) - 1;
numCols = length(lonBin) - 1;
numSquares_1 = numGridRows * numCols;

rows = 11:13;
cols = 5:9;
numIndices = length(rows)*length(cols) - 2;
densityIndices_1 = zeros(1, numIndices);
counter = 1;
for r = rows
    for c = cols
        if r == 13 && (c == 7 || c == 8)
            continue
        else
            curIndex = (r - 1)*numCols + c;
            densityIndices_1(counter) = curIndex;
            counter = counter + 1;
        end
    end
end

d0_1 = zeros(1, numSquares_1);
d0_1(densityIndices_1) = 1;
% Recall, index = (row - 1)*numCols + col

% 0.5-degree
% Row 21, 22, 23, 24, 25 and 
% Col 9 to 18
degStep = 0.5;

newLonMin = -98;
newLonMax = newLonMin + ceil((origLonMax-origLonMin)/degStep)*degStep;
newLatMin = 17.5;
newLatMax = newLatMin + ceil((origLatMax - origLatMin)/degStep)*degStep;

lonBin = newLonMin:degStep:newLonMax;
latBin = newLatMin:degStep:newLatMax;

numGridRows = length(latBin) - 1;
numCols = length(lonBin) - 1;
numSquares_half = numGridRows * numCols;

rows = 21:25;
cols = 9:18;
numIndices = length(rows)*length(cols) - 5;
densityIndices_half = zeros(1, numIndices);
counter = 1;
for r = rows
    for c = cols
        if r == 25 && (c == 12 || c == 13 || c == 14 || c == 15 || c == 16)
            continue
        else
            curIndex = (r - 1)*numCols + c;
            densityIndices_half(counter) = curIndex;
            counter = counter + 1;
        end
    end
end
d0_half = zeros(1, numSquares_half);
d0_half(densityIndices_half) = 1;
% 0.25-degree
% 0.25 deg: Row 41 thru 51
% Col 17 to 36
degStep = 0.25;

newLonMin = -98;
newLonMax = newLonMin + ceil((origLonMax-origLonMin)/degStep)*degStep;
newLatMin = 17.5;
newLatMax = newLatMin + ceil((origLatMax - origLatMin)/degStep)*degStep;

lonBin = newLonMin:degStep:newLonMax;
latBin = newLatMin:degStep:newLatMax;

numGridRows = length(latBin) - 1;
numCols = length(lonBin) - 1;
numSquares_quarter = numGridRows * numCols;

rows = 41:51;
cols = 17:36;
numIndices = length(rows)*length(cols);
densityIndices_quarter = zeros(1, numIndices);
counter = 1;
for r = rows
    for c = cols
        curIndex = (r - 1)*numCols + c;
        densityIndices_quarter(counter) = curIndex;
        counter = counter + 1;
    end
end
d0_quarter = zeros(1, numSquares_quarter);
d0_quarter(densityIndices_quarter) = 1;