function [F] = newton(t, y)
n = length(t);

A = zeros(n,n); %create matrix of zeros

for j = 1:n 
    newton_prod = 1; % initialize the first term to work off of in calculations
    A(j,1) = newton_prod;   

    for k = 2:j
        newton_prod = newton_prod*(t(j)-t(k-1)); %indexing of factors being multiplied
        A(j,k) = newton_prod; %fill in the matrix spot
    end
end

x = A\y;

function [out] = evalPolynomial(v)
    out = x(n);
    for i = n-1:-1:1
        out = x(i) + (v - t(i)) * out; %horner
    end
end

F = @evalPolynomial;

end
