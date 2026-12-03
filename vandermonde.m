function [F] = vandermonde(t, y)
%calculates coefficients of the interpolating polynomial using the Vandermonde matrix

n = length(t);

V = zeros(n,n); %create matrix of zeros

  for i = 1:n 
    for j = 1:n
      V(i,j) = t(i)^(j-1); %update matrix spot
    end
  end
  
  x = V\y; %solve for F

  function [out] = evalPolynomial(v)
      out = x(n);
      for k = n-1:-1:1
          out = x(k) + v * out; %horner
      end
  end

  F = @evalPolynomial;
   
end
