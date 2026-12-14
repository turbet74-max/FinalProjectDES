% 1-day timestep
[indices1deg_1, transferMatrix1deg_1] = transferOperator_v3(cellOfStructures, 1, 1);
[indicesHalfDeg_1, transferMatrixHalfDeg_1] = transferOperator_v3(cellOfStructures, 0.5, 1);
[indicesQuarterDeg_1, transferMatrixQuarterDeg_1] = transferOperator_v3(cellOfStructures, 0.25, 1);
[indicespoint1deg_1, transferMatrixpoint1deg_1] = transferOperator_v3(cellOfStructures, 0.1, 1);

% 2-day timestep
[indices1deg_2, transferMatrix1deg_2] = transferOperator_v3(cellOfStructures, 1, 2);
[indicesHalfDeg_2, transferMatrixHalfDeg_2] = transferOperator_v3(cellOfStructures, 0.5, 2);
[indicesQuarterDeg_2, transferMatrixQuarterDeg_2] = transferOperator_v3(cellOfStructures, 0.25, 2);
[indicespoint1deg_2, transferMatrixpoint1deg_2] = transferOperator_v3(cellOfStructures, 0.1, 2);

% 12-hour timestep
[indices1deg_12hr, transferMatrix1deg_12hr] = transferOperator_v3(cellOfStructures, 1, 0.5);
[indicesHalfDeg_12hr, transferMatrixHalfDeg_12hr] = transferOperator_v3(cellOfStructures, 0.5, 0.5);
[indicesQuarterDeg_12hr, transferMatrixQuarterDeg_12hr] = transferOperator_v3(cellOfStructures, 0.25, 0.5);
[indicespoint1deg_12hr, transferMatrixpoint1deg_12hr] = transferOperator_v3(cellOfStructures, 0.1, 0.5);

% 4-day timestep
[indices1deg_4, transferMatrix1deg_4] = transferOperator_v3(cellOfStructures, 1, 4);
[indicesHalfDeg_4, transferMatrixHalfDeg_4] = transferOperator_v3(cellOfStructures, 0.5, 4);
[indicesQuarterDeg_4, transferMatrixQuarterDeg_4] = transferOperator_v3(cellOfStructures, 0.25, 4);
[indicespoint1deg_4, transferMatrixpoint1deg_4] = transferOperator_v3(cellOfStructures, 0.1, 4);
