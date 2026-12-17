function c = bisekcija (f ,a,b,n)
% Halves [a,b] via midpoint c=(a+b)/2, keeping the subinterval with a sign change.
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
        c = mean([a,b]);
        if(f(c)*f(a) <= 0)
            b = c;
        else
            a = c;
        end
    end
end