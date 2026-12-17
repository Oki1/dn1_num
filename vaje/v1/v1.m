f1 = @(x) x^2 - 2;
c1 = bisekcija(f1, 1, 2, 20);
c1r = regula_falsi(f1, 1, 2, 20);
fprintf('Test 1 (x^2 - 2): Calculated = %.6f RF = %.6f | Expected = %.6f\n', c1, c1r, sqrt(2));
f2 = @(x) cos(x) - x;
c2 = bisekcija(f2, 0, 1, 20);
c2r = regula_falsi(f2, 0, 1, 20);
fprintf('Test 2 (cos(x) - x): Calculated = %.6f RF = %f | Expected = %.6f\n', c2, c2r, fzero(f2, [0, 1]));