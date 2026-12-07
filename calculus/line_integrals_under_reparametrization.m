clear; clc; close all;

% (a) Same curve with two parametrizations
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

% (b) Trapezoidal approximations and reference value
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

% (c) Exact values without speed factors (computed by hand)
fprintf('Without speed, gamma: %.6f\n',3/2);
fprintf('Without speed, eta:   %.6f\n',4/3);

% (d) Verification of the reparametrized integral
IetaExact = integral(h,0,1,'AbsTol',1e-12,'RelTol',1e-12);
fprintf('Integral for eta = %.12f\n',IetaExact);
