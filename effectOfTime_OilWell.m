% In this program, all degree is half-degree. We seek to compare how the
% oil-well rich distribution evolves forward in time according to the
% differently-defined Markov chain transition matrix: the one built from
% 1-day timestep data, 2-day timestep data, and 4-day timestep data, for
% the same spatial resolution (0.5 degrees). 

% Half-degree
P_half_1 = variants_v2(1).P;
P_half_2 = variants_v2(2).P;
P_half_4 = variants_v2(3).P;

indices_half_1 = variants_v2(1).keptIndices;
indices_half_2 = variants_v2(2).keptIndices;
indices_half_4 = variants_v2(3).keptIndices;

week1_degHalf_1 = propagateForward(indices_half_1, P_half_1, d0_half, 0.5, 12);
month1_degHalf_1 = propagateForward(indices_half_1, P_half_1, d0_half, 0.5, 32);

week1_degHalf_2 = propagateForward(indices_half_2, P_half_2, d0_half, 0.5, 6);
month1_degHalf_2 = propagateForward(indices_half_2, P_half_2, d0_half, 0.5, 16);

week1_degHalf_4 = propagateForward(indices_half_4, P_half_4, d0_half, 0.5, 3);
month1_degHalf_4 = propagateForward(indices_half_4, P_half_4, d0_half, 0.5, 8);

visualizeDistribution(0.5, d0_half)
title('Initial Distribution, 0.5-degree grid, 1-day timestep')

visualizeDistribution(0.5, week1_degHalf)
title('Day 12, 0.5-degree grid, 1-day timestep')

visualizeDistribution(0.5, month1_degHalf)
title('Day 32, 0.5-degree grid, 1-day timestep')

visualizeDistribution(0.5, d0_half)
title('Initial Distribution, 0.5-degree grid, 2-day timestep')
visualizeDistribution(0.5, week1_degHalf)
title('Day 12, 0.5-degree grid, 2-day timestep')
visualizeDistribution(0.5, month1_degHalf)
title('Day 32, 0.5-degree grid, 2-day timestep')

visualizeDistribution(0.5, d0_half)
title('Initial Distribution, 0.5-degree grid, 4-day timestep')
visualizeDistribution(0.5, week1_degHalf)
title('Day 12, 0.5-degree grid, 4-day timestep')
visualizeDistribution(0.5, month1_degHalf)
title('Day 32, 0.5-degree grid, 4-day timestep')