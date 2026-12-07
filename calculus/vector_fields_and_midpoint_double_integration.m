%% Problem 6
clear; close all; clc;

%% (a)
% div V = dP/dx + dQ/dy; curl_z V = dQ/dx - dP/dy.
fieldName = {'F'; 'G'; 'H'};
divergence = [3; 0; 3];
curlZ = [0; 2; 2];
results = table(fieldName, divergence, curlZ, ...
    'VariableNames', {'Field', 'Divergence', 'Curl_z'});
disp(results);

%% (b)
[X, Y] = meshgrid(linspace(-1, 1, 9));
Fx = 2*X;        Fy = Y;
Gx = -Y;         Gy = X;
Hx = Fx + Gx;    Hy = Fy + Gy;

arrowScale = 0.10;  % Same positive multiplier for all arrows.
f = figure('Color','w','Position',[100 100 1200 395]);

U = {Fx, Gx, Hx};
V = {Fy, Gy, Hy};
names = {'F(x,y) = (2x, y)', 'G(x,y) = (-y, x)', ...
         'H(x,y) = (2x-y, x+y)'};
colors = {[0.11 0.43 0.70], [0.85 0.34 0.20], [0.18 0.57 0.45]};

for k = 1:3
    subplot(1,3,k);
    quiver(X, Y, arrowScale*U{k}, arrowScale*V{k}, 0, ...
        'Color', colors{k}, 'LineWidth', 1.2, 'MaxHeadSize', 0.9);
    axis equal;
    xlim([-1.4, 1.4]); ylim([-1.4, 1.4]);
    xticks(-1:0.5:1); yticks(-1:0.5:1);
    grid on; box on;
    xlabel('x'); ylabel('y'); title(names{k});
end
sgtitle(sprintf('Common arrow factor = %.2f; automatic scaling OFF', arrowScale));
exportgraphics(f, 'Problem6_vector_fields.png', 'Resolution', 200);

%% (c) Interpretation
% F has div=3, curl_z=0: spreading without local rotation.
% G has div=0, curl_z=2: rotation without local spreading.
% H has div=3, curl_z=2, because div and curl are linear.

%% Problem 7
% A = {(x,y) in [0,1]^2 : x <= y}
% f(x,y) = x^2 * exp(-2*x^3 + y^2 - x*y)

clear; close all; clc;
f = @(x,y) x.^2 .* exp(-2*x.^3 + y.^2 - x.*y);

%% (a)
% integrate y from x to 1, then x from 0 to 1.
% Equivalent: integrate x from 0 to y, then y from 0 to 1.
Inum = integral2(f, 0, 1, @(x)x, @(x)ones(size(x)), ...
    'AbsTol',1e-12, 'RelTol',1e-12);
fprintf('Integral over A = %.12f\n', Inum);

fig1 = figure('Color','w','Position',[100 100 560 490]);
patch([0 0 1], [0 1 1], [0.29 0.62 0.88], ...
    'FaceAlpha',0.32,'EdgeColor','none');
hold on;
plot([0 1],[0 1],'k-','LineWidth',1.8);
plot([0 1 1 0 0],[0 0 1 1 0],'k-','LineWidth',0.9);
text(0.20,0.76,'A: x <= y','FontSize',14);
axis equal; xlim([0 1]); ylim([0 1]);
xlabel('x'); ylabel('y'); title('Integration region A'); grid on;
exportgraphics(fig1,'Problem7_domain.png','Resolution',200);

%% (b)
Nvalues = [10; 20; 40; 80];
Svalues = zeros(size(Nvalues));
for k = 1:numel(Nvalues)
    N = Nvalues(k);
    m = ((1:N) - 0.5)/N;       % Midpoints on each axis
    [X,Y] = meshgrid(m,m);
    Z = f(X,Y);
    Z(X > Y) = 0;              % Extension by 0 outside A
    Svalues(k) = sum(Z(:))/N^2;
end
absError = abs(Svalues - Inum);
results = table(Nvalues, Svalues, absError, ...
    'VariableNames', {'N','S_N','AbsError'});
disp(results);

fig2 = figure('Color','w','Position',[100 100 650 440]);
plot(Nvalues, Svalues, '-o', 'LineWidth',1.6, 'MarkerSize',7); hold on;
yline(Inum, '--', 'LineWidth',1.5);
xlabel('N'); ylabel('Integral estimate');
title('Convergence of midpoint Riemann sums');
legend('Midpoint S_N','Numerical integral','Location','northeast');
grid on;
exportgraphics(fig2,'Problem7_convergence.png','Resolution',200);

%% (c)
% Changing f on the diagonal does not change the integral (zero area).
% It does change the finite sums because N midpoints lie on the diagonal.
% Their contribution is O(1/N), tending to zero as N increases.

%% Q&A
% Why does changing a function on a zero-area curve leave its double integral unchanged, but potentially change a finite Riemann sum?