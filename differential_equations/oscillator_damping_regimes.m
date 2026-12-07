% Exercise 5(c)
close all
clearvars
clc

% constants
k = 101;    
m = 1;      
c = 2;   

% initial conditions
x0 = 1;   
v0 = 0;   

% time interval for plotting
t0 = 0;
t1 = 10;
t = linspace(0, 10, 4000);

% UNDAMPED
% Convert to first-order system: y = [x; v], v = x'
ode_undamped = @(t,y) [y(2); -(k/m)*y(1)];

y0 = [x0; v0];
[tU, yU] = ode45(ode_undamped, [t0 t1], y0);

xU = yU(:,1);   % displacement

% UNDERDAMPED
ode_underdamped = @(t,y) [y(2); -(c/m)*y(2) - (k/m)*y(1)];

[tD, yD] = ode45(ode_underdamped, [t0 t1], y0);

xD = yD(:,1);

% AMPLITUDE
alpha = c/(2*m);                      % decay rate
omega_d = sqrt(k/m - alpha^2);        % damped frequency

C1 = x0;
C2 = (v0 + alpha*C1)/omega_d;

R = sqrt(C1^2 + C2^2);                % constant amplitude factor
A = R*exp(-alpha*t);                  % amplitude curve

figure
plot(tU, xU, 'LineWidth', 1.5)
hold on
plot(tD, xD, 'LineWidth', 1.5)
plot(t,  A,  'LineWidth', 1.5)    
grid on
xlabel('t')
ylabel('x(t)')
title('Undamped and underdamped oscillation, plus amplitude curve')
legend('Undamped x(t)', 'Underdamped x(t)', 'Amplitude of underdamped', ...
       'Location', 'best')

%% Exercise 6(c)
close all
clearvars
clc

% initial conditions
x0 = 1;  
v0 = 0;  

% time interval
t0 = 0;
t1 = 10;
tspan = [t0 t1];
t = linspace(t0, t1, 4000);

% UNDAMPED
kU = 4;  mU = 1;  cU = 0;

ode_undamped = @(t,y) [y(2); -(kU/mU)*y(1)];

y0 = [x0; v0];
[tU, yU] = ode45(ode_undamped, tspan, y0);
xU = yU(:,1);

% CRITICALLY DAMPED
kC = 4;  mC = 1;  cC = 4;

ode_critical = @(t,y) [y(2); -(cC/mC)*y(2) - (kC/mC)*y(1)];

[tC, yC] = ode45(ode_critical, tspan, y0);
xC = yC(:,1);

% OVERDAMPED
kO = 2;  mO = 1;  cO = 3;

ode_over = @(t,y) [y(2); -(cO/mO)*y(2) - (kO/mO)*y(1)];

[tO, yO] = ode45(ode_over, tspan, y0);
xO = yO(:,1);

figure
plot(tU, xU, 'LineWidth', 1.5)
hold on
plot(tO, xO, 'LineWidth', 1.5)
plot(tC, xC, 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('x(t)')
title('Undamped vs Overdamped vs Critically Damped (x(0)=1, x''(0)=0)')
legend('Undamped (k=4,m=1,c=0)', ...
       'Overdamped (k=2,m=1,c=3)', ...
       'Critically damped (k=4,m=1,c=4)', ...
       'Location', 'best')