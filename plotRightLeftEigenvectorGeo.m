function plotRightLeftEigenvectorGeo(varIndex, varStruc, degStep, topN, ignoreFirst)
for k = (ignoreFirst+1):(ignoreFirst+topN)
    leftEigVector = varStruc(varIndex).realEigLeft(:, k);
    rightEigVector = varStruc(varIndex).realEigRight(:, k);
    curEigValue = varStruc(varIndex).realEigVals(k);
    figure
    plotEigenvectorGeo(varStruc(varIndex).keptIndices, leftEigVector, degStep)
    title(sprintf('%s | Left-Mode %d (lambda = %.4f)', varStruc(varIndex).name, k, curEigValue), 'Interpreter', 'none');
    figure
    title(sprintf('%s | Right-Mode %d (lambda = %.4f)', varStruc(varIndex).name, k, curEigValue), 'Interpreter', 'none');
    plotEigenvectorGeo(varStruc(varIndex).keptIndices, rightEigVector, degStep)
end
end