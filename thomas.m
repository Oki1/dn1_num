function [l,u] = thomas (a ,b,c)
n = length(a);
% thomas izvede thomasov algoritem za LU razcep .
%
% Vhodni podatki :
% a glavna diagonala matrike ,
% b diagonala nad glavno diagonalo matrike ,
% c diagonala pod glavno diagonalo matrike ,
%
% Izhodni podatki :
% l diagonala pod glavno diagonalo enic matrike L v LU
% razcepu A ( ostali elementi L so enaki 0) ,
% u glavna diagonala matrike U v LU razcepu matrike A
% ( diagonala nad glavno diagonalo je enaka b , vsi
% ostali elementi U so enaki 0) .
    l = zeros(n-1, 1);
    u = a;
    for i = 2:n
        l(i-1) = c(i-1) / u(i-1);
        u(i) = u(i) - l(i-1)*b(i-1);
    end
end