%% Exercise Set 5
%% Exercise 1
close all
clearvars
clc

% 1(b) Numerical solution of y'' + 2y' + 3y = 0, y(1)=-2, y'(1)=1
% Trick: make it first-order with y1=y, y2=y'
tspan = [1 20];
y0 = [-2; 1];                 % [y(1); y'(1)]
[t,Y] = ode45(@ode_ex1b, tspan, y0);

figure;
plot(t, Y(:,1), 'LineWidth', 1.5);
grid on;
xlabel('t'); ylabel('y(t)');
title("Ex1(b): numerical solution");

% 1(c) Predator-prey (Lotka-Volterra), x(0)=20, y(0)=500
tspan = [0 2000];             % long enough to see behavior
z0 = [20; 500];               % [x; y]
[t,Z] = ode45(@ode_predprey, tspan, z0);

figure;
plot(t, Z(:,1), 'LineWidth', 1.5); hold on
plot(t, Z(:,2), 'LineWidth', 1.5);
grid on;
xlabel('t'); ylabel('Population');
legend('x (prey)','y (predator)','Location','best');
title("Ex1(c): predator-prey (numerical)");

% 1(e) Symbolic solution with dsolve
syms y1(t) y2(t)
ode1 = diff(y1,t) == y1 - 2*y2;
ode2 = diff(y2,t) == 3*y1 - 4*y2;
conds = [y1(1)==-1, y2(1)==1];

S = dsolve([ode1, ode2], conds);
y1sol = simplify(S.y1);
y2sol = simplify(S.y2);

tt = linspace(1,10,400);
y1v = double(subs(y1sol, t, tt));
y2v = double(subs(y2sol, t, tt));

figure;
plot(tt, y1v, 'LineWidth', 1.5); hold on
plot(tt, y2v, 'LineWidth', 1.5);
grid on;
xlabel('t'); ylabel('y_1, y_2');
legend('y_1(t)','y_2(t)','Location','best');
title("Ex1(e): symbolic solution");

% 1(f) Try predator-prey symbolically (should fail: nonlinear xy terms)
syms x(t) p(t)
pp1 = diff(x,t) == 0.3*x - 0.005*x*p;
pp2 = diff(p,t) == -0.5*p + 0.003*x*p;

try
    dsolve([pp1, pp2], [x(0)==20, p(0)==500]);
    disp("Ex1(f): symbolic solution found (unexpected).");
catch
    disp("Ex1(f): dsolve fails (expected) -> system is nonlinear (x*p terms).");
end

function dy = ode_ex1b(~, y)
% y(1)=y, y(2)=y'
dy = [y(2);
      -2*y(2) - 3*y(1)];
end

function dz = ode_predprey(~, z)
% z(1)=x (prey), z(2)=y (predator)
x = z(1);
p = z(2);
dz = [0.3*x - 0.005*x*p;
     -0.5*p + 0.003*x*p];
end

%% Exercise 2
close all
clearvars
clc

% 2(a) Tanks:
V1 = 200; V2 = 200;           % liters
q_in  = 12;                    % pure water -> tank1 (L/min)
q_out = 12;                    % out of tank2 (L/min)
q21   = 4;                     % tank2 -> tank1 (L/min)
q12   = q_in + q21;            % tank1 -> tank2 (L/min) for constant volumes (=16)

% Matrix form y' = A*y + b
A = [-q12/V1,        q21/V2;
      q12/V1, -(q21+q_out)/V2];

y0 = [10; 20];                 % y1(0)=10 kg, y2(0)=20 kg
tspan = [0 500];

% Part (a): no input
b = [0; 0];
[tA, YA] = ode45(@(t,y) A*y + b, tspan, y0);

figure;
plot(tA, YA(:,1), 'LineWidth', 1.5); hold on
plot(tA, YA(:,2), 'LineWidth', 1.5);
grid on;
xlabel('t (min)'); ylabel('Salt (kg)');
legend('y_1 (tank 1)','y_2 (tank 2)','Location','best');
title("Ex2(a): tanks, no added salt");

disp("Ex2(a) -> limit is 0 kg in both tanks (all salt washes out).");
disp("Approx at end of sim [y1;y2] (kg):");
disp(YA(end,:).');

% Part (b): constant input 0.5 kg/min into tank 1
b = [0.5; 0];
[tB, YB] = ode45(@(t,y) A*y + b, tspan, y0);

figure;
plot(tB, YB(:,1), 'LineWidth', 1.5); hold on
plot(tB, YB(:,2), 'LineWidth', 1.5);
grid on;
xlabel('t (min)'); ylabel('Salt (kg)');
legend('y_1 (tank 1)','y_2 (tank 2)','Location','best');
title("Ex2(b): tanks, +0.5 kg/min into tank 1");

% Steady state: solve A*y + b = 0
y_ss = -A\b;
disp("Ex2(b) steady-state [y1;y2] (kg):");
disp(y_ss);

% (Extra from screenshot) part (c): time-varying input h(t)
h = @(t) 0.02 + 0.01*t;        % kg/min
[tC, YC] = ode45(@(t,y) A*y + [h(t);0], [0 200], y0);

figure;
plot(tC, YC(:,1), 'LineWidth', 1.5); hold on
plot(tC, YC(:,2), 'LineWidth', 1.5);
grid on;
xlabel('t (min)'); ylabel('Salt (kg)');
legend('y_1','y_2','Location','best');
title("Extra (c): tanks, h(t)=0.02+0.01t");

% 2(b) Eigenvalues/eigenvectors
M = [1 0; 3 4];
[V,D] = eig(M);                % columns of V = eigenvectors

d1 = D(1,1);                   % pick first eigenvalue
v1 = V(:,1);                   % its eigenvector
len_v1 = norm(v1);             % length (2-norm)

disp("Eigenvalues:");
disp(diag(D));
disp("Chosen d1:");
disp(d1);
disp("Chosen v1:");
disp(v1);
disp("||v1||:");
disp(len_v1);

% MATLAB typically gives normalized eigenvectors (norm 1), sign may flip.

%% Exercise 3
close all
clearvars
clc

% Constants (given)
g = 9.81;      % m/s^2
m = 1;         % kg
k = 0.5;       % drag constant
s0 = 100;      % initial height (m)
v0 = 0;        % initial velocity (m/s)

% 3(a) Animation review: point moving on y = sin(x), x in [0, 2*pi]
x = linspace(0, 2*pi, 600);
y = sin(x);

figure;
plot(x, y, 'LineWidth', 1.5);  % draw ONCE
grid on;
axis([0 2*pi -1.2 1.2]);
xlabel('x'); ylabel('sin(x)');
title('3(a): point moving along sin(x)');

hp = plot(x(1), y(1), 'o', 'MarkerSize', 10, 'LineWidth', 2); % marker ONCE

for i = 1:length(x)
    set(hp, 'XData', x(i), 'YData', y(i));   % update only the marker
    drawnow
    pause(0.01)   % slow enough to see motion (try 0.02 if needed)
end

% 3(b)(i) Symbolic solutions for s(t) and v(t)
% Meaning of ICs (this task): start at 100 m, dropped from rest.
syms t s(t)

% No air resistance:  m*s'' + m*g = 0
ode_no = m*diff(s,t,2) + m*g == 0;
conds_no = [s(0) == s0, subs(diff(s,t), t, 0) == v0];
s_no = dsolve(ode_no, conds_no);
v_no = diff(s_no, t);

% With air resistance: m*s'' + k*s' + m*g = 0
ode_drag = m*diff(s,t,2) + k*diff(s,t) + m*g == 0;
conds_drag = [s(0) == s0, subs(diff(s,t), t, 0) == v0];
s_drag = dsolve(ode_drag, conds_drag);
v_drag = diff(s_drag, t);

% Plot on a reasonable time interval (object hits ground ~ 4–5 s)
tmax = 5;
tt = linspace(0, tmax, 400);

s_no_val   = double(subs(s_no,   t, tt));
s_drag_val = double(subs(s_drag, t, tt));
v_no_val   = double(subs(v_no,   t, tt));
v_drag_val = double(subs(v_drag, t, tt));

figure;
plot(tt, s_no_val, 'LineWidth', 1.5); hold on
plot(tt, s_drag_val, 'LineWidth', 1.5);
grid on;
axis([0 tmax -30 110])
xlabel('t (s)'); ylabel('s(t) (m)');
title('3(b)(i): position s(t)');
legend('No drag','With drag','Location','best');

figure;
plot(tt, v_no_val, 'LineWidth', 1.5); hold on
plot(tt, v_drag_val, 'LineWidth', 1.5);
grid on;
xlabel('t (s)'); ylabel('v(t) (m/s)');
title('3(b)(i): velocity v(t)');
legend('No drag','With drag','Location','best');

% Reasonableness (short): drag slows the fall, v(t) approaches a terminal value.

% 3(a) (from screenshot 2): Solve the same ODEs NUMERICALLY with ode45
tspan = [0 tmax];

% State y = [s; v]
[t1, Y1] = ode45(@(t,y) fall_no_drag(t,y,g),          tspan, [s0; v0]);
[t2, Y2] = ode45(@(t,y) fall_with_drag(t,y,g,m,k),    tspan, [s0; v0]);

figure;
plot(t1, Y1(:,1), 'LineWidth', 1.5); hold on
plot(t2, Y2(:,1), 'LineWidth', 1.5);
grid on;
axis([0 tmax -30 110])
xlabel('t (s)'); ylabel('s(t) (m)');
title('3(a): numerical position (ode45)');
legend('No drag','With drag','Location','best');

figure;
plot(t1, Y1(:,2), 'LineWidth', 1.5); hold on
plot(t2, Y2(:,2), 'LineWidth', 1.5);
grid on;
xlabel('t (s)'); ylabel('v(t) (m/s)');
title('3(a): numerical velocity (ode45)');
legend('No drag','With drag','Location','best');

% Animation: marker moves along the NUMERICAL position curves (no redrawing)
t_anim = linspace(0, tmax, 300);
s1 = interp1(t1, Y1(:,1), t_anim);
s2 = interp1(t2, Y2(:,1), t_anim);

figure;
plot(t1, Y1(:,1), 'LineWidth', 1.5); hold on     % draw curves ONCE
plot(t2, Y2(:,1), 'LineWidth', 1.5);
grid on;
axis([0 tmax -30 110])
xlabel('t (s)'); ylabel('s(t) (m)');
title('Animation: moving point on s(t)');
legend('No drag','With drag','Location','best');

h1 = plot(t_anim(1), s1(1), 'o', 'MarkerSize', 10, 'LineWidth', 2); % marker1
h2 = plot(t_anim(1), s2(1), 'o', 'MarkerSize', 10, 'LineWidth', 2); % marker2

for i = 1:length(t_anim)
    set(h1, 'XData', t_anim(i), 'YData', s1(i));
    set(h2, 'XData', t_anim(i), 'YData', s2(i));
    drawnow
    pause(0.01)   % slow enough to see motion (try 0.02 if needed)
end

% Local functions
function dy = fall_no_drag(~, y, g)
% y = [s; v]
s = y(1); %#ok<NASGU>
v = y(2);
dy = [v;
      -g];
end

function dy = fall_with_drag(~, y, g, m, k)
% y = [s; v]
s = y(1); %#ok<NASGU>
v = y(2);
dy = [v;
      -g - (k/m)*v];
end