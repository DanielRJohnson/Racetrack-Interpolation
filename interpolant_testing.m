e_to_the_x_squared = @(x) exp(x^2);
e_x = linspace(0.6, 1, 5);
e_y = arrayfun(e_to_the_x_squared, e_x)';
e_t = linspace(0.6, 1, 1000)'; % more fine data for plotting

one_over_polynomial = @(x) 1 / (1 + 12 * x ^ 2);
one_x = linspace(-1, 1, 15);
one_y = arrayfun(one_over_polynomial, one_x)';
one_t = linspace(-1, 1, 1000)'; % more fine data for plotting

raw_data_x = [1994 1995 1996 1997 1998 1999 2000 2001 2002 2003]';
raw_data_y = [67.052 68.008 69.803 72.024 73.400 72.063 74.669 74.487 74.065 76.777]';
raw_data_t = linspace(1994, 2004, 1000);

% Interpolate e^x^2 with each of the 4 methods

F_e_vand = vandermonde(e_x, e_y);
t_e_vand = arrayfun(F_e_vand, e_t);
y_e_vand = arrayfun(F_e_vand, e_x);

F_e_newton = newton(e_x, e_y);
t_e_newton = arrayfun(F_e_newton, e_t);
y_e_newton = arrayfun(F_e_newton, e_x);

F_e_natural = natural(e_x, e_y);
t_e_natural = arrayfun(F_e_natural, e_t);
y_e_natural = arrayfun(F_e_natural, e_x);

F_e_not_a_knot = not_a_knot(e_x, e_y);
t_e_not_a_knot = arrayfun(F_e_not_a_knot, e_t);
y_e_not_a_knot = arrayfun(F_e_not_a_knot, e_x);

% Interpolate 1 / (12 + x^2) with each of the 4 methods

F_one_vand = vandermonde(one_x, one_y);
t_one_vand = arrayfun(F_one_vand, one_t);
y_one_vand = arrayfun(F_one_vand, one_x);

F_one_newton = newton(one_x, one_y);
t_one_newton = arrayfun(F_one_newton, one_t);
y_one_newton = arrayfun(F_one_newton, one_x);

F_one_natural = natural(one_x, one_y);
t_one_natural = arrayfun(F_one_natural, one_t);
y_one_natural = arrayfun(F_one_natural, one_x);

F_one_not_a_knot = not_a_knot(one_x, one_y);
t_one_not_a_knot = arrayfun(F_one_not_a_knot, one_t);
y_one_not_a_knot = arrayfun(F_one_not_a_knot, one_x);

% Interpolate the raw yearly data with each of the 4 methods

F_raw_vand = vandermonde(raw_data_x, raw_data_y);
t_raw_vand = arrayfun(F_raw_vand, raw_data_t);
y_raw_vand = arrayfun(F_raw_vand, raw_data_x);

F_raw_newton = newton(raw_data_x, raw_data_y);
t_raw_newton = arrayfun(F_raw_newton, raw_data_t);
y_raw_newton = arrayfun(F_raw_newton, raw_data_x);

F_raw_natural = natural(raw_data_x, raw_data_y);
t_raw_natural = arrayfun(F_raw_natural, raw_data_t);
y_raw_natural = arrayfun(F_raw_natural, raw_data_x);

F_raw_not_a_knot = not_a_knot(raw_data_x, raw_data_y);
t_raw_not_a_knot = arrayfun(F_raw_not_a_knot, raw_data_t);
y_raw_not_a_knot = arrayfun(F_raw_not_a_knot, raw_data_x);

% Generate plots with (xi, yi), (ti, p(ti)) to show interpolation

% e^x^2

figure();
theme('light');

subplot(2,2,1); % vand
error = norm(t_e_vand - e_t, 2);
title(sprintf("Vandermonde, 2norm = %.3f", error));
hold on;
plot(e_x, e_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(e_t, t_e_vand, 'r--', DisplayName='Interpolant');
legend();
xlim([min(e_x), max(e_x)]);
ylim([min(e_y), max(e_y)]);
hold off;

subplot(2,2,2); % newton
error = norm(t_e_newton - e_t, 2);
title(sprintf("Newton, 2norm = %.3f", error));
hold on;
plot(e_x, e_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(e_t, t_e_newton, 'r--', DisplayName='Interpolant');
legend();
xlim([min(e_x), max(e_x)]);
ylim([min(e_y), max(e_y)]);
hold off;

subplot(2,2,3); % natural
error = norm(t_e_natural - e_t, 2);
title(sprintf("Natural Cubic Spline, 2norm = %.3f", error));
hold on;
plot(e_x, e_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(e_t, t_e_natural, 'r--', DisplayName='Interpolant');
legend();
xlim([min(e_x), max(e_x)]);
ylim([min(e_y), max(e_y)]);
hold off;

subplot(2,2,4); % not_a_knot
error = norm(t_e_not_a_knot - e_t, 2);
title(sprintf("Not-A-Knot Cubic Spline, 2norm = %.3f", error));
hold on;
plot(e_x, e_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(e_t, t_e_not_a_knot, 'r--', DisplayName='Interpolant');
legend();
xlim([min(e_x), max(e_x)]);
ylim([min(e_y), max(e_y)]);
hold off;

sgtitle("e^{x^2} over [0.6, 1]");

% 1 / (1 + 12 * x ^ 2)

figure();
theme('light');

subplot(2,2,1); % vand
error = norm(t_one_vand - one_t, 2);
title(sprintf("Vandermonde, 2norm = %.3f", error));
hold on;
plot(one_x, one_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(one_t, t_one_vand, 'r--', DisplayName='Interpolant');
legend();
xlim([min(one_x), max(one_x)]);
ylim([min(one_y), max(one_y)]);
hold off;

subplot(2,2,2); % newton
error = norm(t_one_newton - one_t, 2);
title(sprintf("Newton, 2norm = %.3f", error));
hold on;
plot(one_x, one_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(one_t, t_one_newton, 'r--', DisplayName='Interpolant');
legend();
xlim([min(one_x), max(one_x)]);
ylim([min(one_y), max(one_y)]);
hold off;

subplot(2,2,3); % natural
error = norm(t_one_natural - one_t, 2);
title(sprintf("Natural Cubic Spline, 2norm = %.3f", error));
hold on;
plot(one_x, one_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(one_t, t_one_natural, 'r--', DisplayName='Interpolant');
legend();
xlim([min(one_x), max(one_x)]);
ylim([min(one_y), max(one_y)]);
hold off;

subplot(2,2,4); % not_a_knot
error = norm(t_one_not_a_knot - one_t, 2);
title(sprintf("Not-A-Knot Cubic Spline, 2norm = %.3f", error));
hold on;
plot(one_x, one_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(one_t, t_one_not_a_knot, 'r--', DisplayName='Interpolant');
legend();
xlim([min(one_x), max(one_x)]);
ylim([min(one_y), max(one_y)]);
hold off;

sgtitle("1 / (1 + 12x^2) over [-1, 1]");

% raw data

figure();
theme('light');

subplot(2,2,1); % vand
error = norm(y_raw_vand - raw_data_y, 2);
title(sprintf("Vandermonde, 2norm = %.3f", error));
hold on;
plot(raw_data_x, raw_data_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(raw_data_t, t_raw_vand, 'r--', DisplayName='Interpolant');
legend();
xlim([min(raw_data_x), max(raw_data_x)]);
ylim([min(raw_data_y), max(raw_data_y)]);
hold off;

subplot(2,2,2); % newton
error = norm(y_raw_newton - raw_data_y, 2);
title(sprintf("Newton, 2norm = %.3f", error));
hold on;
plot(raw_data_x, raw_data_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(raw_data_t, t_raw_newton, 'r--', DisplayName='Interpolant');
legend();
xlim([min(raw_data_x), max(raw_data_x)]);
ylim([min(raw_data_y), max(raw_data_y)]);
hold off;

subplot(2,2,3); % natural
error = norm(y_raw_natural - raw_data_y, 2);
title(sprintf("Natural Cubic Spline, 2norm = %.3f", error));
hold on;
plot(raw_data_x, raw_data_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(raw_data_t, t_raw_natural, 'r--', DisplayName='Interpolant');
legend();
xlim([min(raw_data_x), max(raw_data_x)]);
ylim([min(raw_data_y), max(raw_data_y)]);
hold off;

subplot(2,2,4); % not_a_knot
error = norm(y_raw_not_a_knot - raw_data_y, 2);
title(sprintf("Not-A-Knot Cubic Spline, 2norm = %.3f", error));
hold on;
plot(raw_data_x, raw_data_y, 'b.', MarkerSize=20, DisplayName='Data');
plot(raw_data_t, t_raw_not_a_knot, 'r--', DisplayName='Interpolant');
legend();
xlim([min(raw_data_x), max(raw_data_x)]);
ylim([min(raw_data_y), max(raw_data_y)]);
hold off;

sgtitle("Raw Yearly Data over [1994, 2003]");