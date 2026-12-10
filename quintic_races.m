function [x,y,xr,yr,xl,yl,xm,ym,quin_x,quin_y] = quintic_races(track_file,raceline_file)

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
[x_r1,y_r1,x_r2,y_r2,x_l1,y_l1,x_l2,y_l2] = get_guidepoints_quintic(x,y);


% construct bezier interpolant
quin = quintic_bezier(x,y,x_r1,y_r1,x_r2,y_r2,x_l2,y_l2,x_l1,y_l1);

% sample curve
m = length(x);

t = linspace(0,length(x)-1,m);

quin_x = zeros(m,1);
quin_y = zeros(m,1);

for k = 1:m

    p = quin(t(k));

    quin_x(k) = p(1);
    quin_y(k) = p(2);

end

end
