function [L, U] = LU_nopivot(A)
% Eliminates subdiagonal entries without row swaps to factor A = L*U (L unit lower, U upper).
    [n, n] = size(A);
    for j=1:n-1
        for i=j+1:n
            A(i,j) = A(i,j) / A(j,j);
            for k = j+1:n
                A(i,k) = A(i,k) - A(i,j)*A(j,k);
            end
        end
    end
    L = tril(A, -1) + eye(n);
    U = triu(A);
end