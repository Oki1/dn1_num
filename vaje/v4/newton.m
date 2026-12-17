function [x,X,k] = newton (f ,Jf ,x0 ,tol ,N)
% Solves Jf(x_k)*dx = -f(x_k) and updates x_{k+1} = x_k + dx.
% Opis :
% newton izvede Newtonovo metodo za resevanje sistema
% nelinearnih enacb . Iteracije se izvajajo dokler ne
% presezemo stevila korakov N oz . dokler je druga norma
% razlike dveh zaporednih približkov večja od tolerance
% ( ustavimo se torej , ko prvič velja
% norm [( trenutni priblizek ) -( prejsni priblizek ) ] <= tol .
%
% Definicija :
% [x,X,k] = newton (f ,Jf ,x0 ,tol ,N)
%
% Vhodni podatki :
% f preslikava , ki doloca nelinearni sistem f(x) = 0 ,
% Jf Jacobijeva matrika preslikave f ,
% x0 zacetni priblizek ( stolpec ) ,
% tol toleranca ujemanja dveh zaporednih priblizkov ,
% N maksimalno stevilo korakov iteracije
%
% Izhodni podatek :
% x koncni priblizek za resitev sistema f(x) = 0
% X matrika , ki vsebuje vse izracunane priblizke
% ( vkljucno z x0 )
% k stevilo izvedenih korakov metode
    x = x0;
    X = [x];
    for k = 1:N
        last = x;
        dx = Jf(last)\-f(last);
        x = x + dx;
        X(:,end+1) = x;
        if(norm(dx, 2) <= tol) 
            break
        end
    end
end