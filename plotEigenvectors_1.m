% Select the variants to analyze
targetNames = ["OneDeg_1day", "OneDeg_2day", "OneDeg_4day", "HalfDeg_1day", "HalfDeg_2day", "HalfDeg_4day", "QuarterDeg_1day", "QuarterDeg_2day", "QuarterDeg_4day"];
selectionIndices = find(ismember(string({variants.name}), targetNames));

maxN = 25; % Number of leading eigenvalues to display on the spectrum plot
figure
hold on
colors = lines(length(selectionIndices)); % Pick matlab default colors for each SCC

for j = 1:length(selectionIndices)
    v = selectionIndices(j);
    P = variants(v).P;
    
    % Compute eigenvectors
    [R, D, W] = eig(P);
    eigVals = diag(D);
    
    % Sort descending by eigenvalue magnitude
    [~, order] = sort(abs(eigVals), 'descend');
    eigVals = eigVals(order);
    R = R(:, order);
    L = W(:, order); 
    
    % Save back into struct
    variants(v).eigVals = eigVals;
    variants(v).R       = R; % Columns = right eigenvectors (basins of attraction)
    variants(v).L       = L; % Columns = left eigenvectors  (almost-invariant sets)
    
    % Plot |lambda_n| vs index n
    nShow = min(maxN, length(eigVals));
    figure(1)
    hold on
    plot(1:nShow, abs(eigVals(1:nShow)), 'Color', colors(j, :), 'MarkerSize', 6, 'DisplayName', strrep(variants(v).name, '_', '\_'));
    figure(2)
    hold on
    plot(1:nShow, abs(real(eigVals(1:nShow))), 'Color', colors(j, :), 'MarkerSize', 6, 'DisplayName', strrep(variants(v).name, '_', '\_'));
    plot(1:nShow, imag((eigVals(1:nShow))), 'Color', colors(j, :), 'MarkerSize', 6, 'DisplayName', strrep(variants(v).name, '_', '\_'));
end
figure(1)
xlabel('Eigenvalue Index n');
ylabel('Eigenvalue Magnitude |\lambda_n|');
title('Leading Eigenvalue Spectrum Across Space-Time Variants');
legend('Location', 'southwest');
xlim([1, maxN]);
ylim([0.6, 1.02]);
figure(2)
xlabel('Eigenvalue Index n');
ylabel('Eigenvalue Real, Imag Magnitudes');
title('Leading Eigenvalue Spectrum Across Space-Time Variants');
legend('Location', 'southwest');
xlim([1, maxN]);
ylim([0, 1.02]);