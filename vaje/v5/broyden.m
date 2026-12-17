function [x,X,k] = broyden (f ,B0 ,x0 ,tol ,N)
% Solves B_k*dx = -f(x_k), sets x_{k+1} = x_k + dx, and rank-1 updates B_k using df.
% Opis :
% broyden izvede Broydenovo metodo za resevanje sistema
% nelinearnih enacb . Iteracije se izvajajo dokler ne presezemo
% stevila korakov N oz . dokler je druga norma razlike dveh
% zaporednih približkov večja od tolerance ( ustavimo se torej ,
% ko prvič velja
% norm [( trenutni priblizek ) -( prejsni priblizek ) ] <= tol).
%
% Vhodni podatki :
% f preslikava , ki doloca nelinearni sistem f(x) = 0 ,
% B0 zacetni priblizek za Broydenovo matriko ,
% x0 zacetni priblizek ( stolpec ) ,
% tol toleranca relativnega ujemanja dveh zaporednih
% priblizkov ,
% N maksimalno stevilo korakov iteracije
%
% Izhodni podatki :
% x koncni priblizek za resitev sistema f(x) = 0
% X matrika , ki vsebuje vse izracunane priblizke
% ( vkljucno z x0 )
% k stevilo izvedenih korakov metode

    x = x0;
    B = B0;
    X = [x];
    for k = 1:N
        last = x;
        dx = B\-f(last);
        x = x + dx;
        X(:,end+1) = x;

        

        if(norm(dx, 2) <= tol) 
            break
        end
        df = f(x)-f(last);
        B = B + ((df - B*dx) / (norm(dx)^2)) * dx';
    end
end