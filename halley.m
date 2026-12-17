function [x,X,k] = halley (f ,df ,ddf ,x0 ,tol ,N)
% halley izvede Halleyevo metodo . Iteracije se izvajajo
% dokler ne presezemo stevila korakov N oz . dokler je
% absolutna razlika dveh zaporednih približkov večja od
% tolerance
% ( ustavimo se torej , ko prvič velja abs [( trenutni
%priblizek ) -( prejsni priblizek ) ] <= tol).
%
% Vhodni podatki :
% f dana funkcija ,
% df prvi odvod funkcije f ,
% ddf drugi odvod funkcije f ,
% x0 zacetni priblizek ,
% tol toleranca absolutnega ujemanja dveh
% zaporednih priblizkov
% N maksimalno stevilo korakov metode .
%
% Izhodni podatki :
% x zadnji priblizek izracunan z Halleyevo metodo ,
% X seznam vseh priblizkov ,
% k stevilo opravljenih korakov metode .
    x = x0;
    X = [x0];
    for k=1:N
        dx = (f(x)*df(x))/(df(x)^2-1/2*f(x)*ddf(x));
        x = x-dx;
        X(end+1) = x;
        if(abs(dx)<=tol)
            break;
        end
    end

end