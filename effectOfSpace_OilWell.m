% In this program, all timesteps are 1-day. One-degree. We seek to compare 
% how the oil-well rich distribution evolves forward in time according to the
% differently-defined Markov chain transition matrix: the one built from
% 1-deg spatial data, 0.5-deg spatial data, and 0.25-deg spatial data, for
% the same temporal resolution (1 day timesteps). 

P_1_1 = variants_v2(7).P;
indices_1_1 = variants_v2(7).keptIndices;
week1_deg1 = propagateForward(indices_1_1, P_1_1, d0_1, 1, 7);
month1_deg1 = propagateForward(indices_1_1, P_1_1, d0_1, 1, 30);

visualizeDistribution(1, d0_1)
title('Initial Distribution, 1-degree grid, 1-day timestep')


visualizeDistribution(1, week1_deg1)
title('Week 1, 1-degree grid, 1-day timestep')


visualizeDistribution(1, month1_deg1)
title('Month 1, 1-degree grid, 1-day timestep')
% Half-degree
P_half_1 = variants_v2(1).P;
indices_half_1 = variants_v2(1).keptIndices;

week1_degHalf = propagateForward(indices_half_1, P_half_1, d0_half, 0.5, 7);
month1_degHalf = propagateForward(indices_half_1, P_half_1, d0_half, 0.5, 30);


visualizeDistribution(0.5, d0_half)
title('Initial Distribution, 0.5-degree grid, 1-day timestep')


visualizeDistribution(0.5, week1_degHalf)
title('Week 1, 0.5-degree grid, 1-day timestep')


visualizeDistribution(0.5, month1_degHalf)
title('Month 1, 0.5-degree grid, 1-day timestep')
% Quarter-degree
P_quarter_1 = variants_v2(4).P;
indices_quarter_1 = variants_v2(4).keptIndices;

week1_degQuarter = propagateForward(indices_quarter_1, P_quarter_1, d0_quarter, 0.25, 7);
month1_degQuarter = propagateForward(indices_quarter_1, P_quarter_1, d0_quarter, 0.25, 30);


visualizeDistribution(0.25, d0_quarter)
title('Initial Distribution, 0.25-degree grid, 1-day timestep')


visualizeDistribution(0.25, week1_degQuarter)
title('Week 1, 0.25-degree grid, 1-day timestep')


visualizeDistribution(0.25, month1_degQuarter)
title('Month 1, 0.25-degree grid, 1-day timestep')