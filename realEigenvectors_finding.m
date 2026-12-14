realEigenvectors = struct();
len = length(variants_v2); % Variants v2 holds 1, 2, and 4 day matrices.

for v = 1:len
    curEig = variants_v2(v).eigVals; % Remember this is already sorted by mag
    curIndices = find(abs(imag(curEig))<1e-6);
    realEig = curEig(curIndices);
    variants_v2(v).realEigVals = realEig;
    variants_v2(v).realEigLeft = real(variants_v2(v).L(:, curIndices));
    variants_v2(v).realEigRight = real(variants_v2(v).R(:, curIndices));
end

variants_v2(1).keptIndices = indicesHalfDeg_1;
variants_v2(2).keptIndices = indicesHalfDeg_2;
variants_v2(3).keptIndices = indicesHalfDeg_4;

variants_v2(4).keptIndices = indicesQuarterDeg_1;
variants_v2(5).keptIndices = indicesQuarterDeg_2;
variants_v2(6).keptIndices = indicesQuarterDeg_4;

variants_v2(7).keptIndices = indices1deg_1;
variants_v2(8).keptIndices = indices1deg_2;
variants_v2(9).keptIndices = indices1deg_4;




