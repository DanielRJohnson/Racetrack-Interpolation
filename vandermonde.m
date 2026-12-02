function [F] = vandermonde(x, y)
%calculates coefficients of the interpolating polynomial using the Vandermonde matrix

n = length(x)

V = zeros(n,n); %create matrix of zeros

  for i = 1:n-1 
    for j = 1:n-1 
      V(i,j) = t(i)^(j-1); %update matrix spot
    end
  end
  
  F = V\y; %solve for F
   
end
