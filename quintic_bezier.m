
function [F] = quintic_bezier(x,y,x_r,y_r,x_r2,y_r2,x_l2,y_l2,x_l,y_l)


n = length(x);

A = zeros(n-1, 6);
B = zeros(n-1, 6);

for i = 1 : n-1

    %coeffs for x
    A(i,1) = x(i);

    A(i,2) = 5 * (x_r(i) - x(i));

    A(i,3) = 10 * (x(i) - 2*x_r(i) + x_r2(i));

    A(i,4) = 10 * (-x(i) + 3*x_r(i) - 3*x_r2(i) + x_l2(i));

    A(i,5) = 5 * (x(i) - 4*x_r(i) + 6*x_r2(i) - 4*x_l2(i) + x_l(i));

    A(i,6) = -x(i) + 5*x_r(i) - 10*x_r2(i) + 10*x_l2(i)- 5*x_l(i) + x(i+1);


    %coeffs for y
    B(i,1) = y(i);

    B(i,2) = 5 * (y_r(i) - y(i));

    B(i,3) = 10 * (y(i) - 2*y_r(i)+ y_r2(i));

    B(i,4) = 10 * (-y(i) + 3*y_r(i) - 3*y_r2(i) + y_l2(i));

    B(i,5) = 5 * (y(i) - 4*y_r(i)+ 6*y_r2(i) - 4*y_l2(i)+ y_l(i));

    B(i,6) = -y(i) + 5*y_r(i)- 10*y_r2(i) + 10*y_l2(i)- 5*y_l(i) + y(i+1);

end


    function [out] = eval_bezier(t)

        j = floor(t) + 1; % correct segment
        j = min(j, n-1); % max of n-1
        j = max(1, j); % min of 1

        s = t - (j-1); % fraction of segment, 0 to 1

        % horner of a0 + a1*s + a2*s^2 + a3*s^3 + a4*s^4 + a5*s^5

        out_x = A(j,1) + s * (A(j,2) + s *(A(j,3) + s * (A(j,4) + s * (A(j,5) + s * A(j,6)))));

        out_y = B(j,1) + s * (B(j,2) + s * (B(j,3) + s * (B(j,4) + s * (B(j,5) + s * B(j,6)))));

        out = [out_x; out_y];

    end

F = @eval_bezier;

end
