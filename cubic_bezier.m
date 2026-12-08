function [F] = cubic_bezier(x, y, x_r_gp, y_r_gp, x_l_gp, y_l_gp)
    % takes data x, y along with the guidepoints on the left and right
    % for each point. these should have the same length for indexing 
    % reasons, but the "right" ones should be padded with a dummy value
    % on the end and the "left" ones at the beginning.
    n = length(x);
    A = zeros(n-1, 4);
    B = zeros(n-1, 4);

    for i = 1 : n-1 % eqns from text
        A(i, 1) = x(i);
        A(i, 2) = 3 * (x_r_gp(i) - x(i));
        A(i, 3) = 3 * (x(i) + x_l_gp(i+1) - 2 * x_r_gp(i));
        A(i, 4) = x(i+1) - x(i) + 3 * x_r_gp(i) - 3 * x_l_gp(i+1);

        B(i, 1) = y(i);
        B(i, 2) = 3 * (y_r_gp(i) - y(i));
        B(i, 3) = 3 * (y(i) + y_l_gp(i+1) - 2 * y_r_gp(i));
        B(i, 4) = y(i+1) - y(i) + 3 * y_r_gp(i) - 3 * y_l_gp(i+1);
    end

    function [out] = eval_bezier(t)
        j = floor(t) + 1; % correct segment
        j = min(j, n-1); % max of n-1
        j = max(1, j); % min of 1
        s = t - (j-1); % fraction of segment, 0 to 1
        % horner of a0 + a1s + a2s^2 + a3s^3
        out_x = A(j, 1) + s * (A(j, 2) + s * (A(j, 3) + s * A(j, 4)));
        out_y = B(j, 1) + s * (B(j, 2) + s * (B(j, 3) + s * B(j, 4)));
        out = [out_x; out_y];
    end

    F = @eval_bezier;
end