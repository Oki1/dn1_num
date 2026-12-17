A = [ 10, -2,  1,  0,  1;
    -2,  8, -1,  2,  0;
    1, -1,  9, -3,  1;
    0,  2, -3,  7, -1;
    1,  0,  1, -1,  6 ]
R = chol(A)
R'*R-A

disp("------");

f = @(x, y) [x^5+y^5-5*x*y-1; x^2+y*exp(y^2)-1];
%vector form
fv = @(v) f(v(1), v(2));

%f(x,y) = [f1(x), f2(y)]
%Jf =  [f1_x, f1_y; f2_x, f2_y]

Jf = @(x,y) [5*x^4-5*y 5*y^4-5*x; 2*x exp(y^2)*(1+2*y^2)];
Jfv = @(v) Jf(v(1), v(2));
x0 = [0.5;-0.5];
tol = 1e-5;
N = 100;
[x, X, k] = newton(fv, Jfv, x0, tol, N);
fprintf("Found solution for ");
disp(f);
disp(x);
fprintf("after %i iterations. Trace:\n", k);
disp(X);
fsolve(fv, x0)