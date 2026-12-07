
clear; clc; close all;

%% 6
x = linspace(0.01, 1.99, 100);
[X1, X2] = meshgrid(x, x);
F = X2 .* sqrt(X1);

% (a)
figure(1);
surf(X1, X2, F);
xlabel('x1');
ylabel('x2');
zlabel('f(x1,x2)');
title('Problem 6(a): Graph of f');
colorbar;
grid on;

% (b)
levels = linspace(0.2, 2.4, 8);
figure(2);
[C, h] = contour(X1, X2, F, levels, ...
    'LineWidth', 1.5);
clabel(C, h);
xlabel('x1');
ylabel('x2');
title('Problem 6(b): Level Sets');
axis equal;
grid on;

% (c)
[gX1, gX2] = meshgrid(linspace(0.2,1.8,13));

G1 = gX2 ./ (2*sqrt(gX1));
G2 = sqrt(gX1);

Gnorm = sqrt(G1.^2 + G2.^2);
U = G1 ./ Gnorm;
V = G2 ./ Gnorm;

figure(3);
contour(X1, X2, F, levels, 'LineWidth', 1.5);
hold on;
quiver(gX1, gX2, U, V, 0.5, 'k');
xlabel('x1');
ylabel('x2');
title('Problem 6(c): Gradient and Level Sets');
axis equal;
grid on;
hold off;


%% 7
f = @(x1,x2) x1.^2 + 3*x2.^2;

% (a)
a = [1, 1];
Df = [2*a(1), 6*a(2)];

ell = @(x1,x2) 4 + 2*(x1-1) + 6*(x2-1);

disp('Problem 7(a)');
disp('Df(a) =');
disp(Df);
disp('l(x1,x2) = 2*x1 + 6*x2 - 4');

% (b)
[x1, x2] = meshgrid(linspace(0.5,1.5,100));

Zf = f(x1,x2);
Zl = ell(x1,x2);

figure(4);
surf(x1, x2, Zf, ...
    'FaceAlpha', 0.7, 'EdgeColor', 'none');
hold on;
surf(x1, x2, Zl, ...
    'FaceAlpha', 0.5, 'EdgeColor', 'none');

xlabel('x1');
ylabel('x2');
zlabel('z');
title('Problem 7(b): Function and Linear Approximation');
legend('f(x1,x2)', 'l(x1,x2)');
grid on;
hold off;

% (c)
t = [1e-1; 1e-2; 1e-3; 1e-4];
error = abs(f(1+t,1-t) - ell(1+t,1-t));
h_norm = sqrt(2) .* t;

ratio = error ./ h_norm;

Results = table(t, ratio, ...
    'VariableNames', {'t', 'ErrorRatio'});

disp('Problem 7(c):');
disp(Results);

%% Q&A
% Why is the gradient vector always perpendicular to a level curve at points where the gradient is nonzero?