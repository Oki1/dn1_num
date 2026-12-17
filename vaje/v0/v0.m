% parametri
b = 3; t = 4; L = -3; U = 5;
% mantise
c = 0:b-1;
M = zeros(b^t ,1);
i = 1;
for c1 = c
    for c2 = c
        for c3 = c
            for c4 = c
                M(i) = (b.^-(1:t))*[ c1; c2 ; c3; c4];
                i = i+1;
            end
        end
    end
end
% normalizirana števila
d = U-L+1;
bm = b ^(t -1);
Xpn = zeros (( b-1)*bm , d);
for i = 0: d -1
    Xpn (: ,i+1) = M(bm+1: end) * b ^(L+i);
end
Xpn = Xpn (:) ;
Xn = [-Xpn(end:-1:1); Xpn ];
% denormalizirana števila
Xpd = M (2:bm) * b^L;
Xd = [-Xpd(end:-1:1); Xpd ];
% predstavljiva števila ( brez 0 , Inf , - Inf in NaN )
X = [ Xn(1:end/2); Xd(1: end /2) ; Xpd ; Xpn ];
