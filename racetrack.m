function [x,y,xr, yr, xl, yl, xm,ym,bez_x,bez_y] = racetrack(track_file, raceline_file)

    % loading and initializing track dataset
    track = readmatrix(track_file);

    x = track(:,1);
    y = track(:,2);

    wr = track(:,3);
    wl = track(:,4);

    %calculating road edges
    dx = gradient(x); %calculate tangent vector from venterline
    dy = gradient(y);

    L = sqrt(dx.^2 + dy.^2); %magnitude of vector

    nx = -dy ./ L; %unit vector
    ny = dx ./ L;

    xr = x + wr .* nx; %right edge of road
    yr = y + wr .* ny;  

    xl  = x - wl.*nx; %left edge of road
    yl  = y - wl.*ny;

    % loading and initializing raceline dataset
    raceline = readmatrix(raceline_file);

    xm = raceline(:,1);
    ym = raceline(:,2);

    % generate guidepoints
    [x_r, y_r, x_l, y_l] = get_guidepoints_c2(x,y);
    

    % construct bezier interpolant
    bez = cubic_bezier(x,y,x_r,y_r,x_l,y_l);

    % sample curve
    m = 3*length(x);

    tt = linspace(0,length(x)-1,m);

    bez_x = zeros(m,1);
    bez_y = zeros(m,1);

    for k = 1:m

        p = bez(tt(k));

        bez_x(k) = p(1);
        bez_y(k) = p(2);

    end

end
