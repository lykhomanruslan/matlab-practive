% Problem 6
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

% Problem 7
% f(x,y) = 2*x^2 + y^2
% gamma(t) = (cos(t), 2*sin(t))
% sigma(t) = (cos(t), sqrt(2)*sin(t))
clear; close all; clc;

t = linspace(0,2*pi,601); % at least 400 equally spaced values
xg = cos(t);       yg = 2*sin(t);
xs = cos(t);       ys = sqrt(2)*sin(t);

% (a) Level curves of f, with both parametrised curves
[x,y] = meshgrid(linspace(-1.8,1.8,401), ...
                 linspace(-2.3,2.3,401));
F = 2*x.^2 + y.^2;
figure(1);
[C,h] = contour(x,y,F,[0.5 1 2 3 4 5 6 8], ...
                'LineWidth',1.0,'LineColor',[0.6 0.6 0.6]);
clabel(C,h,'FontSize',8);
hold on;
pg = plot(xg,yg,'b-','LineWidth',2.3);
ps = plot(xs,ys,'r--','LineWidth',2.3);
legend([h pg ps],{'Level curves','gamma(t)','sigma(t)'}, ...
       'Location','northeastoutside');
axis equal;
xlim([-1.8 1.8]); ylim([-2.3 2.3]);
xlabel('x'); ylabel('y');
title('Problem 7: Level curves and the two paths');
hold off;
% sigma is contained in the f=2 level curve.

% (b) Function values along the paths
wg = 2.*xg.^2 + yg.^2;   % 2 + 2*sin(t).^2
ws = 2.*xs.^2 + ys.^2;   % identically 2

% The gradient of f is [4*x; 2*y].
% Tangent vectors gamma' = [-sin(t); 2*cos(t)] and
%                 sigma' = [-sin(t); sqrt(2)*cos(t)].
dxg = -sin(t);       dyg = 2*cos(t);
dxs = -sin(t);       dys = sqrt(2)*cos(t);
dg = (4.*xg).*dxg + (2.*yg).*dyg;  % 2*sin(2*t)
ds = (4.*xs).*dxs + (2.*ys).*dys;  % zero (roundoff ~1e-15)

figure(2);
subplot(2,1,1);
plot(t,wg,'b-','LineWidth',2); hold on;
plot(t,ws,'r--','LineWidth',2);
xlabel('t (radians)'); ylabel('w(t)');
title('Values of f along the paths');
legend('w_{gamma}(t)','w_{sigma}(t)','Location','best');
xlim([0 2*pi]); grid on;
hold off;

subplot(2,1,2);
plot(t,dg,'b-','LineWidth',2); hold on;
plot(t,ds,'r--','LineWidth',2);
xlabel('t (radians)'); ylabel('d(t)');
title('Gradient dot tangent vector');
legend('d_{gamma}(t)','d_{sigma}(t)','Location','best');
xlim([0 2*pi]); grid on;
hold off;

% (c) w_gamma increases on (0,pi/2) and (pi,3*pi/2),
% decreases on (pi/2,pi) and (3*pi/2,2*pi).
% d_gamma = w_gamma' = 2*sin(2*t): positive/negative accordingly.
% d_sigma = 0 since f(sigma(t)) = 2 is constant.
% Even though grad f(sigma(t)) ~= 0, it is perpendicular to sigma'(t).

%% Q&A
% If the gradient is perpendicular to a level curve, how should we interpret this at a point where the gradient is zero?