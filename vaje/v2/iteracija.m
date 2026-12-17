function [x,X,k] = iteracija (g ,x0 ,tol ,N)
    % Computes next iterate via x_{k+1} = g(x_k) until |x_{k+1}-x_k| <= tol.
    % iteracija izvede navadno iteracijo za dano iteracijsko
    % funkcijo in začetni priblizek . Iteracije se izvajajo dokler
    % ne presežemo števila korakov N oz . dokler je absolutna
    % razlika dveh zaporednih približkov večja od tolerance
    % ( ustavimo se torej , ko prvič velja
    % abs [( trenutni priblizek ) -( prejsni priblizek ) ] <= tol).
    %
    % Vhodni podatki :
    % g iteracijska funkcija ,
    % x0 zacetni priblizek ,
    % tol toleranca absolutnega ujemanja dveh zaporednih
    % približkov ,
    % N maksimalno stevilo korakov iteracije .
    %
    % Izhodni podatki :
    % x zadnji priblizek izračunan z navadno iteracijo ,
    % X seznam vseh približkov ( vključno z x0),
    % k število opravljenih korakov .
    X = [x0];
    x = x0;
    for k = 1:N
        last = x;
        x = g(x);
        X(end+1) = x;
        if(abs(last-x) <= tol)
            break
        end
    end
end