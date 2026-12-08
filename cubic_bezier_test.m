ellipse = @(t) [5 * cos(3 * t); 2 * sin(3 * t)];
hypotrochoid = @(t) [2 * cos(t) + 5 * cos((2 * t) / 3); 
                       2 * sin(t) - 5 * sin((2 * t) / 3)];
butterfly = @(t) [sin(t) .* (exp(cos(t)) - 2 * cos(4 * t) - sin(t/12).^5); 
                    cos(t) .* (exp(cos(t)) - 2 * cos(4 * t) - sin(t/12).^5)];

function [x, y] = get_xy_lin(f, l, r, n)
    range = linspace(l, r, n);
    xys = arrayfun(f, range, UniformOutput=false);
    xys = [xys{:}];
    x = xys(1, :);
    y = xys(2, :);
end

function [x, y] = get_xy_cheb(f, l, r, n)
    % Chebyshev spacing, more points around edges (found on google)
    range = 0.5 * (l + r) + 0.5 * (r - l) * cos(linspace(0, pi, n));
    xys = arrayfun(f, range, UniformOutput=false);
    xys = [xys{:}];
    x = xys(1, :);
    y = xys(2, :);
end

function [x_r, y_r, x_l, y_l] = get_guidepoints_c1(x, y)
    % xi(t) = a0 + a1t + a2t^2 + a3t^3 =>
    % xi'(t) = a1 + 2a2t + 3a3t^2.
    % xi'(1) = xi+1'(0) => 
    % a1 + 2a2 + 3a3 (all at i) = a1 (at i+1) => C1 (same for bs and ys)
    % shown more on paper

    dx = gradient(x);
    dy = gradient(y);

    x_r = x + dx / 3;
    y_r = y + dy / 3;
    x_l = x - dx / 3;
    y_l = y - dy / 3;
end

function [x_r, y_r, x_l, y_l] = get_guidepoints_c2(x, y)
    % xi''(t) = 2a2 + 6a3t.
    % x''(1) = xi+1''(0) =>
    % 2a2 + 6a3 (all at i) = 2a2 (at i+1) => C2 (same for bs and ys)
    % shown more on paper
    
    % todo
end

order = { % to loop over examples
    ellipse, 0, 2 * pi, 50, @get_xy_lin, @get_guidepoints_c1;
    hypotrochoid, -3 * pi, 3 * pi, 50, @get_xy_lin, @get_guidepoints_c1;
    butterfly, -pi, pi, 50, @get_xy_lin, @get_guidepoints_c1;

    ellipse, 0, 2 * pi, 50, @get_xy_cheb, @get_guidepoints_c1;
    hypotrochoid, -3 * pi, 3 * pi, 50, @get_xy_cheb, @get_guidepoints_c1;
    butterfly, -pi, pi, 50, @get_xy_cheb, @get_guidepoints_c1;
};

m = 500; % number of samples for the bezier function
for i = 1 : size(order, 1)
    [f, l, r, n, space_f, gp_f] = order{i, :};
    [x, y] = space_f(f, l, r, n);
    [x_r, y_r, x_l, y_l] = gp_f(x, y);
    
    bez = cubic_bezier(x, y, x_r, y_r, x_l, y_l);
    [bez_x, bez_y] = space_f(bez, 0, length(x) - 1, m);
    
    figure();
    hold on;
    theme("light");
    scatter(x, y);
    plot(bez_x, bez_y);
    hold off;
end