%% Exercise 1
close all
clearvars
clc

%% a)
% odefun is a function handle that represents f(t,y) in the ODE y' = f(t,y).
odefun = @(t, y) -0.2*y;
% tspan defines the time interval where we want the solution.
tspan = [0, 5];
% y0 is the initial value y(t0), here t0 = 0, left endpoint.
y0 = 1.5;
[T, Y] = ode45(odefun, tspan, y0);

% b)
figure
plot(T, Y, 'LineWidth', 2)
grid on
xlabel('t')
ylabel('y(t)')
% T: time values chosen by ode45
% Y: numerical approximation of y(t) at each time in T

% c)
% y' = -0.2y  =>  dy/y = -0.2 dt
% ln|y| = -0.2 t + C  =>  y(t) = C*exp(-0.2 t)
% Using y(0)=1.5 gives C = 1.5
y_exact = 1.5*exp(-0.2*T);
hold on
plot(T, y_exact, 'r.', 'MarkerSize', 12)
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northeast')

%% d)
odefun = @(t, y) 0.4*y;
tspan = [0, 3];
y0 = 0.6;
[T, Y] = ode45(odefun, tspan, y0);
% y' = 0.4y => y(t) = C*exp(0.4 t)
% y(0)=0.6 => C=0.6
y_exact = 0.6*exp(0.4*T);

figure
plot(T, Y, 'LineWidth', 2)
hold on
plot(T, y_exact, 'r.', 'MarkerSize', 12)
grid on
xlabel('t')
ylabel('y(t)')
title("y' - 0.4y = 0, y(0)=0.6")
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northwest')

%% e) 
odefun = @(t, y) 0.4*y;
tspan = [-3, 3]; 
y0 = 0.6;     
[T, Y] = ode45(odefun, tspan, y0);
y_verify = 0.6*exp(0.4*T + 1.2);

figure
plot(T, Y, 'LineWidth', 2)
hold on
plot(T, y_verify, 'r.', 'MarkerSize', 12)
grid on
xlabel('t')
ylabel('y(t)')
title("y' - 0.4y = 0, y(-3)=0.6 on [-3,3]")
legend('ode45 numerical', 'verification (red dots)', 'Location', 'northwest')

%% Exercise 2
close all
clearvars
clc

%% (a) y' + x*y = 0, y > 0
xspan = [0, 5];
odefun_a = @(x,y) -x*y;
y0_a = 2;
[Xa, Ya] = ode45(odefun_a, xspan, y0_a);
% y(0) = C*exp(0) = C = y0
C_a = y0_a;
Yexact_a = C_a*exp(-(Xa.^2)/2);

figure
plot(Xa, Ya, 'LineWidth', 2)
hold on
plot(Xa, Yexact_a, 'r.', 'MarkerSize', 12)
grid on
xlabel('x')
ylabel('y(x)')
title("(a) y' + x y = 0")
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northeast')

%% (b) y' + y = 1, y > 1
xspan = [0, 5];
odefun_b = @(x,y) 1 - y;
y0_b = 2;
[Xb, Yb] = ode45(odefun_b, xspan, y0_b);
% y(0) = 1 + C = y0  =>  C = y0 - 1
C_b = y0_b - 1;
Yexact_b = 1 + C_b*exp(-Xb);

figure
plot(Xb, Yb, 'LineWidth', 2)
hold on
plot(Xb, Yexact_b, 'r.', 'MarkerSize', 12)
grid on
xlabel('x')
ylabel('y(x)')
title("(b) y' + y = 1")
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northeast')

%% (c) y' + y = x
xspan = [0, 5];
odefun_c = @(x,y) x - y;
y0_c = 0;
[Xc, Yc] = ode45(odefun_c, xspan, y0_c);
% y(0) = 0 - 1 + C = y0  =>  C = y0 + 1
C_c = y0_c + 1;
Yexact_c = Xc - 1 + C_c*exp(-Xc);

figure
plot(Xc, Yc, 'LineWidth', 2)
hold on
plot(Xc, Yexact_c, 'r.', 'MarkerSize', 12)
grid on
xlabel('x')
ylabel('y(x)')
title("(c) y' + y = x")
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northeast')

%% Exercise 3
close all
clearvars
clc

%% (a)
odefun = @(t,y) 0.4*y;
tspan = [-2, 3];
y0 = 0.6;
[T,Y] = ode45(odefun, tspan, y0);
Y_exact = 0.6*exp(0.4*T + 0.8);

figure
plot(T, Y, 'LineWidth', 2)
hold on
plot(T, Y_exact, 'r.', 'MarkerSize', 12)
grid on
xlabel('t')
ylabel('y(t)')
title("Exercise 3(a)")
legend('ode45 numerical', 'exact (red dots)', 'Location', 'northwest')

% (b)
% No, not directly with y(-2)=0.6, because ode45 requires the initial value at the
% left endpoint of tspan. If tspan = [-10, -5], the solver would need y(-10).

% (c)
% tspan ends at 3 (>1)
% has_09_exact = any(T == 0.9);
tspan2 = [-2:0.1:3];
[T2, Y2] = ode45(odefun, tspan2, y0);
has_09_in_T2 = any(T2 == 0.9);

% (d)
% 1.0 is usually stored exactly.
idx1 = find(T2 == 1);  % index
y_at_1 = Y2(idx1);     % y-value

Y2_exact = 0.6*exp(0.4*T2 + 0.8);

figure
plot(T2, Y2, 'LineWidth', 2)
hold on
plot(T2, Y2_exact, 'r.', 'MarkerSize', 12)
plot(1, y_at_1, 'ko', 'MarkerSize', 8, 'LineWidth', 2)
grid on
xlabel('t')
ylabel('y(t)')
title("Marking the point t=1")
legend('ode45 numerical', 'exact (red dots)', 't=1 point', 'Location', 'northwest')

% (e) 
find(T2 == 0.9)
% Correct way
idx09 = find(abs(T2 - 0.9) < 10^(-10));
y_at_09 = Y2(idx09);

plot(0.9, y_at_09, 'ms', 'MarkerSize', 8, 'LineWidth', 2)
legend('ode45 numerical', 'exact (red dots)', 't=1 point', 't=0.9 point', 'Location', 'northwest')