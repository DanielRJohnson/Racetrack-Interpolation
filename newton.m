function [F] = newton(x, y)
n = length(x);

A = zeros(n,n); %create matrix of zeros

  for i = 1:n 
    A(i,1) = 1; %initialize first entry to work off of
  
    for j = 2:n
      newton_prod = 1; % initialize the first term to work off of in calculations
      
      for k = 1:j-1
        newton_prod = newton_prod*(x(i)-x(k)); %indexing of factors being multiplied
      end

      A(i,j) = newton_prod; %fill in the matrix spot
    end
  end
  F = A\y;
end
