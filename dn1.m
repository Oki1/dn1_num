addpath(genpath("vaje")); 
%vaje sem delal na prenosniku zato dodajam tisto kodo v ./vaje

disp("1. NALOGA")
disp("a)")

f = @(x) x*exp(x)+1/(2*exp(1));
tol = 1e-10;
N = 10;
df = @(x) exp(x)+x*exp(x);
ddf = @(x) 2*exp(x) + x*exp(x);

truezero = fzero(f, -2);
[xh, Xh, kh] = halley(f, df, ddf, -1.1, tol, N);
[xs, Xs, ks] = sekantna(f, -1/4, -3, tol, N);

fprintf("Halleyeva metoda izvede %i korakov, sekantna pa %i.\n\n",kh, ks);
fprintf("Približki Halleyeve metode:");
Xh'
fprintf("Napake Halleyeve metode:")
abs(Xh-truezero)'
disp("------")
fprintf("Približki sekantne metode:");
Xs'
fprintf("Napake sekantne metode:");
abs(Xs-truezero)'
disp("-------");
%b)
%bisekcija(), regula_falsi(), iteracija(), tangentna()
disp("2. NALOGA")
disp("a)")
builda = @(ai) [2 5 0 0 0;
    3 1 1 zeros(1,2);
    0 2 ai 5 0;
    0 0 1 3 7;
    zeros(1,3) 2 -5];

as = [-2,-3,-4];
un = [];
ln = [];
for i = 1:3
    Ai = builda(as(i));
    a = diag(Ai);
    n = length(a);
    b = diag(Ai, 1);
    c = diag(Ai, -1);
    [l,u] = thomas(a,b,c);
    %check LU=A
    %n = length(diag(Ai));
    %L = eye(n)+diag(l, -1);
    %U = diag(b, 1)+diag(u);
    %L, U, Ai, L*U
    un(i) = norm(u, 1);
    ln(i) = norm(l, 2);
end
fprintf("Max |ui|1 ="); disp(max(un));
fprintf("Min |li|2 ="); disp(min(ln));
%b)
%LU_nopivot(), [l,u,p]=lu(), C = chol()
