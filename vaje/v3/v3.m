function [A] = geta(n)
    A = diag(-2*[1:n]) + diag(n-[1:n-1], 1) + diag(n-[1:n-1], -1);
end
n=100;
[A] = geta(n);
nf = norm(A, "fro");
n1 = norm(A, 1);
ninf = norm(A, inf);

%disp("A:");
%disp(A);
fprintf("|A|1 = %f |A|f = %f |A|inf = %f\n", n1, nf, ninf);

sqinv = 1/sqrt(n);
lo = [sqinv*nf, sqinv*ninf, sqinv*n1];
hi = [nf, sqrt(n)*ninf, sqrt(n)*n1, sqrt(n1*ninf)];
fprintf("%f <= |A|2 = %f <= %f\n", max(lo),norm(A, 2), min(hi));
disp("-----------");

A = [2 -1 1 4; 4 -3 7 14; 0 -3 18 19; 6 -2 7 14]
[Ln, Un] = LU_nopivot(A)
[Lp, Up, P] = lu(A)

fprintf("|Un|f = %f  |Lp|inf = %f", norm(Un, "fro"), norm(Lp, inf));