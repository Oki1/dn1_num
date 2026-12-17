function [x,X,k] = tangentna (f ,df ,x0 ,tol ,N)
% Computes next iterate via tangent step x_{k+1} = x_k - f(x_k)/f'(x_k).
% tangentna izvede tangentno metodo za dano funkcijo , njen
% odvod in začetni priblizek . Iteracije se izvajajo dokler ne
% presežemo stevila korakov N oz . dokler je absolutna razlika
% dveh zaporednih približkov večja od tolerance
% ( ustavimo se torej , ko prvič velja
% abs [( trenutni priblizek ) -( prejsni priblizek ) ] <= tol).
%
% Vhodni podatki :
% f dana funkcija ,
% df prvi odvod funkcije f ,
% x0 začetni priblizek ,
% tol toleranca absolutnega ujemanja dveh zaporednih
% približkov
% N maksimalno stevilo korakov metode .
%
% Izhodni podatki :
% x zadnji približek izracunan s tangentno metodo ,
% X seznam vseh priblizkov ( vključno z x0),
% k število opravljenih korakov .
    X = [x0];
    x = x0;
    for k = 1:N
        last = x;
        x = last-f(x)/df(x);
        X(end+1) = x;
        if(abs(last-x) <= tol)
            break
        end
    end
end