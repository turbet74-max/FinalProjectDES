function geoPlotStruc(struc, colorPick)
geoaxes
hold on
    for i = 1:length(struc)
        geoplot(struc(i).lat, struc(i).lon, 'color', colorPick)
    end
end