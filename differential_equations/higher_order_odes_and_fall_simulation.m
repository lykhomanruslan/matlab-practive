%% Exercise 1
close all
clearvars
clc

% b
% y1 = y
% y2 = y'
odefun = @(t, y) [ y(2);        % y1' = y2
                  -y(1) ];      % y2' = -y1

tspan = [0 10];
y0    = [1; 0]; 

[T, Y] = ode45(odefun, tspan, y0);

% T is Nx1: time points chosen by ode45
% Y is Nx2: column 1 is y(t), column 2 is y'(t)

figure
plot(T, Y(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Numerical solution: y'''' + y = 0 (ode45)')

% If you plot(T,Y), it draws two curves:
% Y(:,1) is y(t)
% Y(:,2) is y'(t) (extra curve).

syms y(t)
ode   = diff(y,2) + y == 0;
conds = [ y(0) == 1, subs(diff(y,t), t, 0) == 0 ];
yExact = dsolve(ode, conds);

yExactVals = double(subs(yExact, t, T));

hold on
plot(T, yExactVals, 'ro') 
legend('ode45 (numerical)', 'dsolve (exact)', 'Location', 'best')
hold off

% c
odefun2 = @(t, y) [ y(2);                 % y1' = y2
                  -y(1) - 2*y(2) ];       % y2' = -y1 - 2y2

[T2, Y2] = ode45(odefun2, tspan, y0);

figure
plot(T2, Y2(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Numerical solution: y'''' + 2y'' + y = 0 (ode45)')

% Exercise Set x
% Exercise 2: Higher-order ODEs -> 1st-order systems using odeToVectorField

%% Exercise 2
close all
clearvars
clc
% example ODE: y'' + y = 0

% creates a symbolic function y(t)
syms y(t)

% write the ODE as eqn == 0
eqnA = diff(y,2) + y == 0;

% internally creates a state vector Y:
%   Y(1) = y
%   Y(2) = y'
% returns
%   Y'(1) = Y(2)
%   Y'(2) = -Y(1)
VA = odeToVectorField(eqnA);

% convert symbolic vector field -> numeric function handle for ode45
odefunA = matlabFunction(VA, 'Vars', {'t','Y'});

% (b) 
% ODE: y'' + y = 0,  y(0)=1, y'(0)=0, solve on [0,10]

tspan = [0 10];
Y0    = [1; 0];          % [y(0); y'(0)]

[Tb, Yb] = ode45(odefunA, tspan, Y0);

figure
plot(Tb, Yb(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Exercise 2(b): y'''' + y = 0 (ode45 via odeToVectorField)')

odeB   = diff(y,2) + y == 0;
condsB = [ y(0) == 1, subs(diff(y,t), t, 0) == 0 ];
yExactB = dsolve(odeB, condsB);

yExactB_vals = double(subs(yExactB, t, Tb));

hold on
plot(Tb, yExactB_vals, 'ro') 
legend('ode45 (numerical)', 'dsolve (exact)', 'Location', 'best')
hold off

% (c)
eqnC = diff(y,3) + 2*diff(y,1) + y == 0;

VC = odeToVectorField(eqnC);
odefunC = matlabFunction(VC, 'Vars', {'t','Y'});

tspanC = [0 10];       
Y0C    = [1; 1; 0];       % [y(0); y'(0); y''(0)]

[Tc, Yc] = ode45(odefunC, tspanC, Y0C);

figure
plot(Tc, Yc(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Exercise 2(c): y^{(3)} + 2y'' + y = 0 (ode45)')

% (d)(i)
eqnD1 = t*diff(y,2) + t^2*diff(y,1) + y == 0;

VD1 = odeToVectorField(eqnD1);
odefunD1 = matlabFunction(VD1, 'Vars', {'t','Y'});

tspanD = [1 10];   
Y0D1   = [1; 0];      % [y(1); y'(1)]

[Td1, Yd1] = ode45(odefunD1, tspanD, Y0D1);

figure
plot(Td1, Yd1(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Exercise 2(d)(i): t y'''' + t^2 y'' + y = 0')
hold on

try
    condsD1 = [y(1) == 1, subs(diff(y,t), t, 1) == 0];
    yExactD1 = dsolve(eqnD1, condsD1);
    yExactD1_vals = double(subs(yExactD1, t, Td1));
    plot(Td1, yExactD1_vals, 'ro')
    legend('ode45 (numerical)', 'dsolve (symbolic)', 'Location', 'best')
catch
    legend('ode45 (numerical)', 'Location', 'best')
end
hold off

% (d)(ii)
eqnD2 = t^2*diff(y,2) + t*diff(y,1) + y == 0;

VD2 = odeToVectorField(eqnD2);
odefunD2 = matlabFunction(VD2, 'Vars', {'t','Y'});

Y0D2 = [1; 0];    % [y(1); y'(1)]
[Td2, Yd2] = ode45(odefunD2, tspanD, Y0D2);

figure
plot(Td2, Yd2(:,1), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Exercise 2(d)(ii): t^2 y'''' + t y'' + y = 0')
hold on

% Euler-Cauchy type
yExactClosed = cos(log(t));
yClosed_vals = double(subs(yExactClosed, t, Td2));
plot(Td2, yClosed_vals, 'ro')

legend('ode45 (numerical)', 'exact: cos(ln(t))', 'Location', 'best')
hold off

%% Exercise 3
close all
clearvars
clc

% (a)
m = 1;
k = 0.5;
g = 9.81;

Y0 = [100; 0];

% ODE system without air resistance:
% s' = v
% v' = -g
ode1 = @(t, Y) [ Y(2);
                -g ];

% ODE system with linear air resistance:
% s' = v
% v' = -(k/m)*v - g
ode2 = @(t, Y) [ Y(2);
                -(k/m)*Y(2) - g ];

opts = odeset('Events', @hitGround);

tMax = 30; % upper limit

sol1 = ode45(ode1, [0 tMax], Y0, opts);
sol2 = ode45(ode2, [0 tMax], Y0, opts);

tHit1 = sol1.x(end);   % last time point = hit time
tHit2 = sol2.x(end);

tEnd = max(tHit1, tHit2);

% Create smooth time vectors
tPlot1 = linspace(0, tHit1, 400);
tPlot2 = linspace(0, tHit2, 400);

YPlot1 = deval(sol1, tPlot1); % 2xN, row1=s, row2=v
YPlot2 = deval(sol2, tPlot2);

s1 = YPlot1(1,:);
s2 = YPlot2(1,:);

% (a)(i)
figure
plot(tPlot1, s1, 'LineWidth', 1.5)
hold on
plot(tPlot2, s2, '--', 'LineWidth', 1.5)
grid on
xlabel('t (s)')
ylabel('s(t) (m)')
title('Falling object: no drag vs linear air resistance')
legend('No air resistance', 'With air resistance (k=0.5)', 'Location', 'best')

% time from 0 to the later hit time, height from 0 to 100
axis([0 tEnd 0 100])
hold off

% (a)(ii)-(iii) 
N = 250;
tAnim = linspace(0, tEnd, N);

figure
plot(tPlot1, s1, 'LineWidth', 1.5)
hold on
plot(tPlot2, s2, '--', 'LineWidth', 1.5)
grid on
xlabel('t (s)')
ylabel('s(t) (m)')
title('Animation: markers move with correct time progression')
legend('No air resistance', 'With air resistance (k=0.5)', 'Location', 'best')
axis([0 tEnd 0 100])

% Create markers
h1 = plot(0, Y0(1), 'o', 'MarkerSize', 8, 'LineWidth', 1.5);
h2 = plot(0, Y0(1), 'o', 'MarkerSize', 8, 'LineWidth', 1.5);

% Speed factor: larger = faster animation
speed = 8;

tPrev = tAnim(1);
for i = 1:N
    tNow = tAnim(i);

    % Evaluate each solution at current time.
    % After the hit time, keep s=0.
    if tNow <= tHit1
        Ynow1 = deval(sol1, tNow);
        sNow1 = Ynow1(1);
    else
        sNow1 = 0;
    end

    if tNow <= tHit2
        Ynow2 = deval(sol2, tNow);
        sNow2 = Ynow2(1);
    else
        sNow2 = 0;
    end

    % Update marker positions
    set(h1, 'XData', tNow, 'YData', sNow1);
    set(h2, 'XData', tNow, 'YData', sNow2);

    drawnow

    % (a)(iii) pause proportional to Δt
    if i > 1
        pause((tNow - tPrev)/speed);
    end
    tPrev = tNow;
end

hold off

% (b) 
x = linspace(0, 2*pi, 400);
fx = sin(x);

figure
plot(x, fx, 'LineWidth', 1.5)
grid on
xlabel('x')
ylabel('sin(x)')
title('Animation on sin(x) with a moving upward vector')
axis([0 2*pi -1.5 1.5])
hold on

% Moving point
hp = plot(x(1), fx(1), 'o', 'MarkerSize', 8, 'LineWidth', 1.5);

% U=0 (no x component), V=1 (one unit up)
% The extra 0 turns off auto-scaling so the length is exactly 1.
hq = quiver(x(1), fx(1), 0, 1, 0, 'LineWidth', 1.5);

speed2 = 10;
xPrev = x(1);

for i = 1:length(x)
    xNow = x(i);
    yNow = fx(i);

    set(hp, 'XData', xNow, 'YData', yNow);

    % vector stays upward, length 1
    set(hq, 'XData', xNow, 'YData', yNow, 'UData', 0, 'VData', 1);

    drawnow

    if i > 1
        pause((xNow - xPrev)/speed2);
    end
    xPrev = xNow;
end

hold off

% (c)
% 1) Rotate the vector: U=cos(theta), V=sin(theta)
% 2) Make it tangent to sin(x): tangent direction ~ [1, cos(x)] then normalize
% 3) Change its length: multiply by a changing scalar L(i)

% needed for ode45 Events
function [value, isterminal, direction] = hitGround(~, Y)
    % Event triggers when s(t) = 0
    value = Y(1);        % s(t)
    isterminal = 1;      % stop the solver
    direction = -1;      % only when crossing downward (from + to -)
end
