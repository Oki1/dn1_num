function [x,X,k] = sekantna (f ,x0 ,x1 ,tol ,N)
% sekantna izvede sekantno metodo . Iteracije se izvajajo
% dokler ne presezemo stevila korakov N oz . dokler je
% absolutna razlika dveh zaporednih približkov večja od
% tolerance
% ( ustavimo se torej , ko prvič velja abs [( trenutni
%priblizek ) -( prejsni priblizek ) ] <= tol).
%
% Vhodni podatki :
% f funkcija ,
% x0 zacetni priblizek ,
% x1 zacetni priblizek ,
% tol toleranca absolutnega ujemanja dveh zaporednih
% priblizkov
% N maksimalno stevilo korakov iteracije .
%
% Izhodni podatki :
% x zadnji priblizek izracunan s sekantno metodo ,
% X seznam vseh priblizkov ,
% k stevilo opravljenih korakov metode .
    X = [x0, x1];
    for k = 1:N
        dx = (f(X(end))*(X(end)-X(end-1)))/(f(X(end))-f(X(end-1)));
        X(end+1) = X(end) - dx;
        x = X(end);
        if(abs(dx)<=tol) 
            break
        end
    end
end