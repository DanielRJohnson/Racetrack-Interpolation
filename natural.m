function [F] = natural(t, y)

    n = length(t);
    m = 4 * (length(t) - 1); % length of linear system
    
    % linear system
    % vand for "diagonal" chunks of the top half of A
    % n-2 first derivs
    % n-2 second derivs
    % 2 natural eqs
    A = zeros(m, m);
    
    % helper repeat function that maps t1, t2, ... to
    % t1, t2, t2, t3, t3, ... , tn-1, tn-1, tn
    get_t = @(i) t(idivide(int32(i), 2) + 1);
    get_y = @(i) y(idivide(int32(i), 2) + 1);
    
    % "diagonal" vands
    column_start = 1;
    for i = 1 : m/2
        ti = get_t(i); % use relevant t to build vandermonde-like block
        A(i, column_start) = 1;
        A(i, column_start + 1) = ti;
        A(i, column_start + 2) = A(i, column_start + 1) * ti;
        A(i, column_start + 3) = A(i, column_start + 2) * ti;
    
        if mod(i, 2) == 0
            column_start = column_start + 4;
        end
    end
    
    % first derivs, start at second half and end at second half of 
    % the second half but without the last 2 rows (yes it's confusing)
    column_start = 1;
    for i = (m/2) + 1 : (m-2) - (n-2)
        % p1'(t2) = p2'(t2), p2'(t3) = p3'(t3), ...
        ti = t(i - (m/2) + 1); % this time ti is t2, t3, ... tn-1
    
        % A(i, column_start) is already 0
        A(i, column_start + 1) = 1;
        A(i, column_start + 2) = 2 * ti;
        A(i, column_start + 3) = 3 * ti * ti;
    
        % now for "other side"
        % A(i, column_start + 4) is already 0
        A(i, column_start + 5) = -1;
        A(i, column_start + 6) = -A(i, column_start + 2);
        A(i, column_start + 7) = -A(i, column_start + 3);
    
        column_start = column_start + 4;
    end
    
    % second derivs, start at second half of second half and
    % end right before the last 2 rows that are held for natural eqs
    column_start = 1;
    for i = (m-2) - (n-2) + 1 : m - 2
        % p1''(t2) = p2''(t2), p2''(t3) = p3''(t3), ...
        ti = t(i - (m/2) - (n-2) + 1); % t2, t3, ... tn-1
    
        % A(i, column_start) and A(i, column_start + 1) are already 0
        A(i, column_start + 2) = 2;
        A(i, column_start + 3) = 6 * ti;
    
        % A(i, column_start + 4) and A(i, column_start + 5) are already 0
        A(i, column_start + 6) = -2;
        A(i, column_start + 7) = -A(i, column_start + 3);
    
        column_start = column_start + 4;
    end
    
    % 2 natural eqs
    A(m-1, 3) = 2;
    A(m-1, 4) = 6 * t(1);
    
    A(m, m-1) = 2;
    A(m, m) = 6 * t(n);
    
    % rhs is y1, y2, y2, y3, y3, ..., yn-1, yn-1, yn, 0, 0, 0, ...
    rhs = [arrayfun(get_y, 1:(m/2)), zeros(1, m/2)]';
    
    [L, U, P] = lu(A);
    u = L \ (P * rhs);
    x = U \ u;

    function [out] = eval_polynomial(v)
        % binary search for interval that v falls into
        left = 1;
        right = n;
        while right - left > 1
            mid = idivide(int32(left + right), 2);
            if v < t(mid)
                right = mid;
            else
                left = mid;
            end 
        end
        sol_idx = 4 * (left - 1) + 1; % we "passed" the interval
        if sol_idx < 1 % idx goes negative if input is left of t(0)
            sol_idx = 1;
        end
        out = x(sol_idx) + v * (x(sol_idx + 1) + v * ... % horner
            (x(sol_idx + 2) + v * x(sol_idx + 3)));
    end

    F = @eval_polynomial;
end