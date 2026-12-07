%% Problem 6

clear; clc; close all;

f = @(x,y) exp(-(x.^2 + 2*y.^2));

% (a)
x = linspace(-1,1,301);
y = linspace(-1,1,301);
[X,Y] = meshgrid(x,y);
Z = f(X,Y);
theta = linspace(0,2*pi,500);
figure;
[C,h] = contour(X,Y,Z,0.1:0.1:0.9);
clabel(C,h);
hold on;
hD = plot(cos(theta),sin(theta),'k','LineWidth',2);
axis equal;
xlim([-1 1]); ylim([-1 1]);
xlabel('x'); ylabel('y');
title('Level curves of f and boundary of D');
legend(hD,'Boundary of D','Location','best');
grid on;
hold off;
drawnow;

% (b)
Icart = integral2(f,-1,1,@(x) -sqrt(1-x.^2), ...
    @(x) sqrt(1-x.^2),'AbsTol',1e-10,'RelTol',1e-10);
fp = @(theta,r) f(r.*cos(theta),r.*sin(theta));
Ipolar = integral2(@(theta,r) fp(theta,r).*r,0,2*pi,0,1, ...
    'AbsTol',1e-10,'RelTol',1e-10);
fprintf('Cartesian I = %.6f\n',Icart);
fprintf('Polar I     = %.6f\n',Ipolar);
fprintf('Difference  = %.3e\n',abs(Icart-Ipolar));

% (c)
J = integral2(fp,0,2*pi,0,1,'AbsTol',1e-10,'RelTol',1e-10);
fprintf('J           = %.6f\n',J);
fprintf('J - I       = %.6f\n',J-Ipolar);

%% Problem 7

% (a)
s = linspace(0,1,501);
p = 0:0.1:1;
figure;
subplot(1,2,1);
plot(s,s.^2,'b-','LineWidth',1.5); hold on;
plot(p,p.^2,'ro','MarkerFaceColor','r');
axis equal; xlim([0 1]); ylim([0 1]);
xlabel('x'); ylabel('y'); title('\gamma(t) = (t,t^2)');
grid on; hold off;

subplot(1,2,2);
plot(s.^2,s.^4,'b-','LineWidth',1.5); hold on;
plot(p.^2,p.^4,'ro','MarkerFaceColor','r');
axis equal; xlim([0 1]); ylim([0 1]);
xlabel('x'); ylabel('y'); title('\eta(u) = (u^2,u^4)');
grid on; hold off;
drawnow;

% (b)
speedGamma = @(t) sqrt(1+4*t.^2);
speedEta = @(u) 2*u.*sqrt(1+4*u.^4);
g = @(t) (1+t).*speedGamma(t);
h = @(u) (1+u.^2).*speedEta(u);
Iref = integral(g,0,1,'AbsTol',1e-12,'RelTol',1e-12);
N = [20;40;80;160];
Igamma = zeros(size(N));
Ieta = zeros(size(N));
for k = 1:numel(N)
    t = linspace(0,1,N(k)+1);
    u = linspace(0,1,N(k)+1);
    Igamma(k) = trapz(t,g(t));
    Ieta(k) = trapz(u,h(u));
end
ErrorGamma = abs(Igamma-Iref);
ErrorEta = abs(Ieta-Iref);
T = table(N,Igamma,Ieta,ErrorGamma,ErrorEta);
fprintf('Reference value = %.12f\n',Iref);
format long g;
disp(T);

% (c)
fprintf('Without speed, gamma: %.6f\n',3/2);
fprintf('Without speed, eta:   %.6f\n',4/3);

% (d)
IetaExact = integral(h,0,1,'AbsTol',1e-12,'RelTol',1e-12);
fprintf('Integral for eta = %.12f\n',IetaExact);

%% Q&A
% Does the scalar line integral remain unchanged if the reparametrization reverses the direction of the curve?