% `variants` is 1x12 struct array with fields: .name, .dx, .dt, .P
variants = struct();
variants(1).name = 'HalfDeg_1day'
variants(1).dx = 0.5;
variants(1).dt = 1;
variants(1).P = transferMatrixHalfDeg_1;
variants(1).indices = indicesHalfDeg_1;

variants(2).name = 'HalfDeg_2day'
variants(2).dx = 0.5;
variants(2).dt = 2;
variants(2).P = transferMatrixHalfDeg_2;
variants(2).indices = indicesHalfDeg_2;

variants(3).name = 'HalfDeg_4day'
variants(3).dx = 0.5;
variants(3).dt = 4;
variants(3).P = transferMatrixHalfDeg_4;
variants(3).indices = indicesHalfDeg_4;

variants(4).name = 'HalfDeg_12hr'
variants(4).dx = 0.5;
variants(4).dt = 0.5;
variants(4).P = transferMatrixHalfDeg_12hr;
variants(4).indices = indicesHalfDeg_12hr;

variants(5).name = 'QuarterDeg_1day'
variants(5).dx = 0.25;
variants(5).dt = 1;
variants(5).P = transferMatrixQuarterDeg_1;
variants(5).indices = indicesQuarterDeg_1;

variants(6).name = 'QuarterDeg_2day'
variants(6).dx = 0.25;
variants(6).dt = 2;
variants(6).P = transferMatrixQuarterDeg_2;
variants(6).indices = indicesQuarterDeg_2;

variants(7).name = 'QuarterDeg_4day'
variants(7).dx = 0.25;
variants(7).dt = 4;
variants(7).P = transferMatrixQuarterDeg_4;
variants(7).indices = indicesQuarterDeg_4;

variants(8).name = 'QuarterDeg_12hr'
variants(8).dx = 0.25;
variants(8).dt = 0.5;
variants(8).P = transferMatrixQuarterDeg_12hr;
variants(8).indices = indicesQuarterDeg_12hr;

variants(9).name = 'OneDeg_1day'
variants(9).dx = 1;
variants(9).dt = 1;
variants(9).P = transferMatrix1deg_1;
variants(9).indices = indices1deg_1;

variants(10).name = 'OneDeg_2day'
variants(10).dx = 1;
variants(10).dt = 2;
variants(10).P = transferMatrix1deg_2;
variants(10).indices = indices1deg_2;

variants(11).name = 'OneDeg_4day'
variants(11).dx = 1;
variants(11).dt = 4;
variants(11).P = transferMatrix1deg_4;
variants(11).indices = indices1deg_4;

variants(12).name = 'OneDeg_12hr'
variants(12).dx = 1;
variants(12).dt = 0.5;
variants(12).P = transferMatrix1deg_12hr;
variants(12).indices = indices1deg_12hr;

% Analysis section:
nVar = numel(variants);
Name         = strings(nVar, 1);
ActiveBins   = zeros(nVar, 1);
TotalSCC     = zeros(nVar, 1);
LargestSCC   = zeros(nVar, 1);
LargestPct   = zeros(nVar, 1);
ClosedOnly   = zeros(nVar, 1);
ClosedAbsorb = zeros(nVar, 1);
Lambda1Mult  = zeros(nVar, 1);

for v = 1:nVar
    P = variants(v).P;
    N = size(P, 1);

    G = digraph(P);
    [bins, binSizes] = conncomp(G, 'Type', 'strong');

    cOnly = 0;
    cAbs  = 0;
    for c = 1:max(bins) % Loop over SCCs
        idx   = (bins == c);
        p_out = sum(P(idx, ~idx), 'all');
        p_in  = sum(P(~idx, idx), 'all');

        if p_out == 0 && p_in == 0 % Closed only
            cOnly = cOnly + 1;
        elseif p_out == 0 && p_in > 0 % Closed and absorbing
            cAbs = cAbs + 1;
        end
    end

    Name(v)         = variants(v).name;
    ActiveBins(v)   = N;
    TotalSCC(v)     = max(bins);
    LargestSCC(v)   = max(binSizes);
    LargestPct(v)   = 100 * max(binSizes) / N;
    ClosedOnly(v)   = cOnly;
    ClosedAbsorb(v) = cAbs;
    Lambda1Mult(v)  = cOnly + cAbs; % Multiplicity of lambda = 1
end

summaryTable = table(Name, ActiveBins, TotalSCC, LargestSCC, LargestPct, ClosedOnly, ClosedAbsorb, Lambda1Mult);
disp(summaryTable)

variants_v2 = variants;
variants_v2([4 8 12]) = []; % Remove 12-hr
