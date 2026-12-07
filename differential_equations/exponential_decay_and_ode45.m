%% Exercise Set 2
% Exercise 1
close all
clearvars
clc

%% 1(a)(i)
syms x
f(x) = x^2 - 3;

f_at_2 = f(2);

% If you do: f_sym = x^2 - 3, you cannot do f_sym(2).
% You must do: subs(f_sym, x, 2), but for symfun: f(2) works directly.

% 1(a)(ii)
sol_x = solve(f(x) == 4, x);

% 1(a)(iii)
syms y
g(x,y) = 2*x^2 + 3*y^2;

g_23 = g(2,3);

g_x3 = g(x,3);

sol_y = solve(g(1,y) == 14, y);

%% Exercise 1(b)
close all
clearvars
clc

syms y(t) t

k = -0.2;

ode = diff(y,t) == k*y;

% (b)(i)
y_general(t) = dsolve(ode);

% (b)(ii)
cond = y(0) == 2;
y_ivp(t) = dsolve(ode, cond);

y_at_2 = y_ivp(2);
y_at_2_num = double(y_at_2);

figure
fplot(y_ivp, [0 10])
grid on
xlabel('t')
ylabel('y(t)')
title("Solution of y' = -0.2y with y(0)=2")

hold on
plot(2, y_at_2_num, 'o', 'MarkerSize', 8, 'LineWidth', 2)
hold off

%% Exercise 1(c)
% solve y'(t) = -0.2 y(t)
% solve y'(t) = -0.2 y(t), y(0)=2
% return:
% y(t) = C e^(-0.2 t)
% IVP:
% y(t) = 2 e^(-0.2 t)

%% Exercise 2
close all
clearvars
clc

%% (a)
syms y(t) t k
ode = diff(y,t) == k*y;

y_general(t) = dsolve(ode);

% (b)
cond1 = y(0) == 2;
ysol(t,k) = dsolve(ode, cond1);

% (c)
eq_half = ysol(30,k) == sym(1/2); 
k_sol = solve(eq_half, k);

% (d)
k_num = double(k_sol);

% (e)
t_sym = solve(ysol(t,k_sol) == sym(2)/100, t );

t_num = double(t_sym);

%% Exercise 3
close all
clearvars
clc

%% Exercise 3(a)(i)
syms x
f(x) = x^2;

% (ii)
g = @(x) x.^2;

% (iii)
h = matlabFunction(f);

% (iv)
f_pi = f(sym(pi));

h_pi = h(pi);

% (v)
xvec = 1:10000;

tic
fvals_sym = f(xvec);
t_f = toc;

tic
hvals = h(xvec);   
t_h = toc;

% numerical h is much faster than symbolic f.

%% 3(b)(i)
tspan = 0:0.01:10;
y0_list = -5:1:5;

odefun = @(t,y) -y;

figure
hold on
grid on
xlabel('t')
ylabel('y(t)')
title("ode45 solutions of y' = -y for y(0) = -5..5")

tic
for y0 = y0_list
    [t, y] = ode45(odefun, tspan, y0);
    plot(t, y)
end
t_ode45 = toc;

hold off

%% 3(b)(ii)
y0_list = -5:1:5;
syms y(t) t
ode = diff(y,t) == -y;

figure
hold on
grid on
xlabel('t')
ylabel('y(t)')
title("dsolve + fplot solutions of y' = -y for y(0) = -5..5")

tic
for y0 = y0_list
    cond = y(0) == y0;
    ysol_sym(t) = dsolve(ode, cond); 
    fplot(ysol_sym, [0 10])     
end
t_dsolve_fplot = toc;

hold off

%% 3(b)(iii)
y0_list = -5:1:5;
tspan = 0:0.01:10;

figure
hold on
grid on
xlabel('t')
ylabel('y(t)')
title("dsolve -> matlabFunction -> plot, y'=-y, y(0)=-5..5")

tic
for y0 = y0_list
    cond = y(0) == y0;
    ysol_sym(t) = dsolve(ode, cond);    
    ysol_num = matlabFunction(ysol_sym);  

    yvals = ysol_num(tspan);
    plot(tspan, yvals)
end
t_dsolve_to_num = toc;

hold off