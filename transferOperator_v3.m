function [finalIndices, transferMatrix] = transferOperator_v3(cellOfStruc, degStep, days)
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

countMatrix = zeros(numSquares);
% Square numbering row-major, and starts from bottom-right. So grid square i,j
% corresponds to index (i-1)*numGridRows + j. 
% Preprocessing step
for s = 1:length(cellOfStrucReady)
    curStruc = cellOfStrucReady{s};
    for i = 1:length(curStruc) % Loop over drifters
        curLen = length(curStruc(i).lat);
        if curLen <= 1
            continue
        else
            curLon = curStruc(i).lon;
            curLat = curStruc(i).lat;
            % Recall, each square is km x km KILOMETERS
            spatialRows = discretize(curLat, latBin);
            spatialCols = discretize(curLon, lonBin);
            gridVector= (spatialRows - 1)*numGridCols + spatialCols;
            curStruc(i).grid = gridVector; % Apply changes.
        end
    end
    cellOfStrucReady{s} = curStruc; % Apply changes.
end
timeStep = days; % Remember, datenum gives a percentage of a day. So 
% timeStep = 1, and 6 hourly data means we have 0.25 between datenum data.
numStruc = length(cellOfStrucReady);
for s = 1:numStruc
    curStruc = cellOfStrucReady{s};
    len = length(curStruc);
    curGap = curStruc(1).maxGap; % Assuming the structure was normalized.
    % Either 0.417 or 0.25.
    curSkip = round(timeStep / curGap); % Account for numerical error
    for i = 1:len % Loop over drifters
        curLength = length(curStruc(i).lat);
        if curLength<=curSkip
            continue
        else
            for t = 1:curSkip:curLength
                curSquare = curStruc(i).grid(t);
                if t + curSkip > curLength % Can we get a next data point?
                    break
                else
                    nextSquare = curStruc(i).grid(t + curSkip);
                end
                countMatrix(curSquare, nextSquare) = countMatrix(curSquare, nextSquare)+1;
            end
        end
    end
end
transferMatrix = countMatrix;
[finalIndices, transferMatrix] = iterativeCleaning_v3(transferMatrix);

%countMatrix is complete. Next, transferMatrix. 

rowSums = sum(transferMatrix, 2); 
for k = 1:size(transferMatrix, 1)
    transferMatrix(k, :) = transferMatrix(k, :)/rowSums(k);
end
end