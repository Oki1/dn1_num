function c = regula_falsi (f ,a,b,n)
% Secant-line root c=(f(b)*a-f(a)*b)/(f(b)-f(a)) on [a,b], keeping the sign-change bracket.
% Funkcija računa približke za ničlo funkcije f na intervalu
% [a,b] z metodo bisekcije . Predpostavimo , da je funkcija f
% v točkah a in b različno predznačena .
% Vhodni podatki :
% f : dana funkcija
% a,b: krajišči intervala
% n : koliko korakov metode naj se izvede ( oz. koliko
% približkov naj se izračuna )
% Izhodni podatek :
% c : n-ti približek za ničlo funkcije f
    for i = 1:n
        c = (f(b)*a-f(a)*b)/(f(b)-f(a));
        if(f(c)*f(a) <= 0)
            b = c;
        else
            a = c;
        end
    end
end