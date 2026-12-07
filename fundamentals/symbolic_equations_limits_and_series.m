%% Exercise Set 2
% Exercise 1
clearvars
close all
clc
syms x
f(x) = 1/(x^2 + 1);
fplot(f, [0, 4])
%% Exercise Set 2
% Exercise 2
clearvars
close all
clc
f = @(x) 1./(x+0.5).^2 + x;
xv = linspace(0,4,400);
yv = f(xv);
plot(xv, yv)
%% Exercise Set 2
% Exercise 3
clearvars
close all
clc
syms x
solx = solve(x^2 == 4, x)
[tangens, k, cond] = solve(tan(x) == 1, x, 'ReturnConditions', true);
tangens, k, cond
%% Exercise Set 2
% Exercise 4
clearvars
close all
clc
syms x
[solution, ka, conda] = solve(x^2 < 4, x, 'ReturnConditions', true);
solution, conda
syms x y
[xa, ya] = solve([y == x-1, y == -x+1], [x, y]);
answer = [xa, ya]
%% Exercise Set 2
% Exercise 5
clearvars
close all
clc
syms x h
L1 = limit(((x+h)^2 - x^2)/h, h, 0)
L2 = limit(sin(x)/x, x, 0)
syms k
S20 = symsum(1/factorial(k), k, 0, 20);
vpa(S20, 16)
Sinf = symsum(1/factorial(k), k, 0, inf);
vpa(Sinf, 16)
P = symprod(k^2, k, 1, 5)
%% Exercise Set 2
% Exercise 6
clearvars
close all
clc
syms k n
expr = (1/16^k) * ( 4/(8*k + 1) - 2/(8*k + 4) - 1/(8*k + 5) - 1/(8*k + 6) );
p(n) = symsum(expr, k, 0, n);
for i = 0:6
    error = double(abs(pi - p(i)));
    fprintf('n = %d: |pi - p(n)| = %.16f\n', i, error);
end