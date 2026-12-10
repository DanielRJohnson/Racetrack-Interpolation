function [x,y,xr,yr,xl,yl,xm,ym,quin_x,quin_y] = quintic_races10(track_file,raceline_file)

%load track dataset

track = readmatrix(track_file);

x = track(:,1);     
y = track(:,2);

wr = track(:,3);
wl = track(:,4);

%compute road edges from original dataset

dx = gradient(x);
dy = gradient(y);

L = sqrt(dx.^2 + dy.^2);

nx = -dy ./ L;
ny = dx ./ L;

xr = x + wr .* nx;   %right edge
yr = y + wr .* ny;

xl = x - wl .* nx;   %left edge
yl = y - wl .* ny;

%load raceline

raceline = readmatrix(raceline_file);

xm = raceline(:,1);
ym = raceline(:,2);

%downsample 10th waypoints for Bezier

i = 1:10:length(x);

x_ds = x(i);
y_ds = y(i);

% generate guidepoints
[x_r1,y_r1,x_r2,y_r2,x_l1,y_l1,x_l2,y_l2] = get_guidepoints_quintic(x_ds,y_ds);

% construct bezier interpolant
quin = quintic_bezier(x_ds,y_ds,x_r1,y_r1,x_r2,y_r2,x_l2,y_l2,x_l1,y_l1);

% sample curve
m = length(x_ds);

t = linspace(0,length(x_ds)-1,m);

quin_x = zeros(m,1);
quin_y = zeros(m,1);

for k = 1:m

    p = quin(t(k));

    quin_x(k) = p(1);
    quin_y(k) = p(2);

end

end
