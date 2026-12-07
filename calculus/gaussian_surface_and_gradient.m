% Problem 6 - The Gaussian function
% f(x,y) = exp(-(x^2+y^2))
clear; close all; clc;

% (a) Gradient:
% grad f(x,y) = [-2*x*exp(-(x^2+y^2));
%                 -2*y*exp(-(x^2+y^2))]

% (b) Surface on [-2,2] x [-2,2]
v = linspace(-2, 2, 201);
[X,Y] = meshgrid(v,v);
F = exp(-(X.^2 + Y.^2));

figure(1);
surf(X,Y,F,'EdgeColor','none');
shading interp;
colorbar;
xlabel('x'); ylabel('y'); zlabel('f(x,y)');
title('Problem 6: Gaussian surface');
view(45,30);

% Labelled contour curves and the gradient on a coarser grid
figure(2);
[C,h] = contour(X,Y,F,0.1:0.1:0.9,'LineWidth',1.1);
clabel(C,h,'FontSize',8);
hold on;
[qx,qy] = meshgrid(linspace(-1.8,1.8,11));
Fq = exp(-(qx.^2 + qy.^2));
Ux = -2.*qx.*Fq;
Uy = -2.*qy.*Fq;
arrowScale = 0.45;  % one common factor; not individual normalisation
quiver(qx,qy,arrowScale.*Ux,arrowScale.*Uy,0, ...
    'Color',[0.85 0.15 0.15],'LineWidth',1.0);
axis equal;
xlim([-2 2]); ylim([-2 2]);
xlabel('x'); ylabel('y');
title('Gaussian level curves and gradient vectors (scale = 0.45)');
hold off;

% (c) The level curve f(x,y)=c (0<c<1) satisfies:
% x^2 + y^2 = -log(c), a circle of radius sqrt(-log(c)).
% The gradient is perpendicular to the contours and points inward.

% (d) grad f(0,0) = [0;0]; f(0,0) = 1.
% At every (x,y) ~= (0,0), f(x,y) < 1.
% A zero gradient at a single point does not imply a constant function.
