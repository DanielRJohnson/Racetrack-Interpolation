function [x_r1,y_r1,x_r2,y_r2,x_l1,y_l1,x_l2,y_l2] = get_guidepoints_quintic(x,y)

    % first guidepoints from C2

    [x_r1,y_r1,x_l1,y_l1] = get_guidepoints_c2(x,y);

    n = length(x);

    % second guidepoints calculated using first

    x_r2 = 2*x_r1 - x(1:n-1);
    y_r2 = 2*y_r1 - y(1:n-1);

    x_l2 = 2*x_l1 - x(2:n);
    y_l2 = 2*y_l1 - y(2:n);

end