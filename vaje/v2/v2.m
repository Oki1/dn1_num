f = @(x) x^2+log(x);
g1 = @(x) exp(-x^2);
g2 = @(x) (x+exp(-x^2))/2;
g3 = @(x) (2*x^3+exp(-x^2))/(1+2*x^2);


x0=2;
truezero = fzero(f, x0);
tol=1e-10;

fprintf("True zero of f: %f\n", truezero);
[x1,X1,k1]=iteracija(g1, x0, tol, 200);
fprintf("g1 zero N=200: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
[x1,X1,k1]=iteracija(g1, x0, tol, 7);
fprintf("g1 zero N=7: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
fprintf("\n");

[x1,X1,k1]=iteracija(g2, x0, tol, 200);
fprintf("g2 zero N=200: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
[x1,X1,k1]=iteracija(g2, x0, tol, 7);
fprintf("g2 zero N=7: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
fprintf("\n");

[x1,X1,k1]=iteracija(g3, x0, tol, 200);
fprintf("g3 zero N=200: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
[x1,X1,k1]=iteracija(g3, x0, tol, 7);
fprintf("g3 zero N=7: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
fprintf("\n");

df = @(x) 2*x+1/x;
[x1,X1,k1]=tangentna(f, df, x0, tol, 200);
fprintf("newton zero N=200: %f after %i iterations, error %f\n", x1, k1, x1-truezero);
[x1,X1,k1]=tangentna(f, df, x0, tol, 200);
fprintf("newton zero N=7: %f after %i iterations, error %f\n", x1, k1, x1-truezero);