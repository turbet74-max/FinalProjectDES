for v = 1:9
    P = variants_v2(v).P;
    N = size(P, 1);

    G = digraph(P);
    [bins, binSizes] = conncomp(G, 'Type', 'strong');
    binIndicatorClosedOnly = zeros(max(bins), 1);
    binIndicatorClosedAbsorbing = zeros(max(bins), 1);
    for c = 1:max(bins) % Loop over SCCs
        idx   = (bins == c);
        p_out = sum(P(idx, ~idx), 'all');
        p_in  = sum(P(~idx, idx), 'all');

        if p_out == 0 && p_in == 0 % Closed only
            binIndicatorClosedOnly(c) = 1;
        elseif p_out == 0 && p_in > 0 % Closed and absorbing
            binIndicatorClosedAbsorbing(c) = 1;
        end
    end
    variants_v2(v).bins = bins;
    variants_v2(v).binSizes = binSizes;
    variants_v2(v).indicateClosedOnly = binIndicatorClosedOnly;
    variants_v2(v).indicateClosedAbsorbing = binIndicatorClosedAbsorbing;
end