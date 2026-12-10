track_files = dir('tracks/*.csv');
raceline_files = dir('racelines/*.csv');

for i = 1:length(track_files)

    track_file = fullfile(track_files(i).folder,track_files(i).name);

    raceline_file = fullfile(raceline_files(i).folder,raceline_files(i).name);

    [x,y,xr, yr, xl, yl, xm,ym,quin_x,quin_y] = quintic_races10(track_file,raceline_file);


    %plot
    figure
    hold on

    %plot edges of road
    plot(xl,yl,'k')
    plot(xr,yr,'k')

    plot(x,y,'r')
    plot(xm,ym,'g--')
    plot(quin_x,quin_y,'b-.')

    xlabel('meters north')
    ylabel('meters east')
    title(erase(track_files(i).name, '.csv'), 'Quintic With 10th Down-Sample')
    legend('Left Edge', 'Right Edge', 'Centerline','Raceline','Quintic Bezier')

    axis equal
    grid on

    hold off
end
