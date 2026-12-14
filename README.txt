Load GulfDriftersDataset.mat. 

To plot observed trajectories, call geoPlotStruc(gulfDataset, 'blue') for example. 

Then, set cellOfStructures = {gulfDataset}. Then, run runningExperiment2.m to generate the transfer matrices and "kept index" vectors.

Run maskVectors_12_9_2026.m and then maskPlots_12_9_2026.m to plot the domain of grid squares that were KEPT.




----Note, at this point, I dropped the 0.1-degree data because of lack of coverage.


Then, run connected_components_12_9_2026.m to generate the table of connected components, as well as a structure, called variants_v2, which holds the transfer matrices as well as other data. Run variants_addBins.m to add connected component analysis data to the same structure variants_v2.


----Note, at this point, I dropped the 12-hr data because of more components than the rest.

Run plottingConnectedComponents.m next to visualize the connected components.

Run plotEigenvectors_1.m to plot the eigenspectra.

Run realEigenvectors_finding.m to add the vectors of "kept indices" to variants_v2, and then add eigenvectors as well.

Run one line at a time of eigenVectorPlotGeneration to get the top 10-11 eigenvalues and their corresponding eigenvectors plotted geographically.

Then, run findingIndicesForInitialDistribution_OilWells.m to get the initial distribution vectors for the domain from -94 to -89 E, 27.5 to 30.5 N. At first, I excluded some of the land-only squares, but then I realized it was not necessary as I already select only the "kept squares" during the transfer matrix application, in propagateForward function.

Next, run effectOfSpace_OilWell.m and effectOfTime_OilWell.m to get simulations of where an initial distribution goes.
