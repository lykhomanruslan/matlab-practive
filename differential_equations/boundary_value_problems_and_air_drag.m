%% Exercise 1
close all
clearvars
clc

%% b)
syms t y(t)

Dy = diff(y,t);

cond = [y(0) == 1, Dy(0) == 1];

eq1 = diff(y,t,2) - y == 0;         
eq2 = diff(y,t,2) + 2*Dy + y == 0;  
eq3 = diff(y,t,2) + 9*y == 0;    

y1 = dsolve(eq1, cond);
y2 = dsolve(eq2, cond);
y3 = dsolve(eq3, cond);

t0 = 0;
t1 = 3;

f1 = matlabFunction(y1);
f2 = matlabFunction(y2);
f3 = matlabFunction(y3);

tt = linspace(t0, t1, 500);

figure
plot(tt, f1(tt), tt, f2(tt), tt, f3(tt), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title('Solutions with y(0)=1 and y''(0)=1')
legend("y''''-y=0", "y''''+2y''+y=0", "y''''+9y=0", 'Location', 'best')

%% c)
eq4 = diff(y,t) == sin(y) + sin(t);
y4 = dsolve(eq4);

eq5 = diff(y,t,2) + sin(t)*diff(y,t) + y == 0;
y5 = dsolve(eq5);

%% d)
% (i)  y'' - y = 0
%   - ODE, 2nd order
%   - Linear, homogeneous
%   - Constant coefficients
%
% (ii) y'' + 2y' + y = 0
%   - ODE, 2nd order
%   - Linear, homogeneous
%   - Constant coefficients
%
% (iii) y'' + 9y = 0
%   - ODE, 2nd order
%   - Linear, homogeneous
%   - Constant coefficients
%
% (iv) y' = sin(y) + sin(t)
%   - ODE, 1st order
%   - Nonlinear (sin(y))
%   - Non-autonomous
%
% (v)  y'' + sin(t)*y' + y = 0
%   - ODE, 2nd order
%   - Linear, homogeneous
%   - Variable coefficients

% Exercise Set x

%% Exercise 2
close all
clearvars
clc

syms t y(t)
Dy = diff(y,t);              
eq  = diff(y,t,2) + y == 0;  

tt = linspace(0, 12, 800);

% (a)
cond_a1 = [y(1)== 2, Dy(1)==0];
cond_a2 = [y(1)== 0, Dy(1)==0];
cond_a3 = [y(1)==-2, Dy(1)==0];

ya1 = dsolve(eq, cond_a1);
ya2 = dsolve(eq, cond_a2);
ya3 = dsolve(eq, cond_a3);

fa1 = matlabFunction(ya1, 'Vars', t);
fa2 = matlabFunction(ya2, 'Vars', t);
fa3 = matlabFunction(ya3, 'Vars', t);

figure
plot(tt, fa1(tt), tt, fa2(tt), tt, fa3(tt), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title("y'''' + y = 0 with y'(1)=0 and different y(1)")
legend("y(1)=2, y'(1)=0", "y(1)=0, y'(1)=0", "y(1)=-2, y'(1)=0", 'Location','best')

% (b)
cond_b1 = [y(1)==1, Dy(1)==-2];
cond_b2 = [y(1)==1, Dy(1)== 0];
cond_b3 = [y(1)==1, Dy(1)== 2];

yb1 = dsolve(eq, cond_b1);
yb2 = dsolve(eq, cond_b2);
yb3 = dsolve(eq, cond_b3);

fb1 = matlabFunction(yb1, 'Vars', t);
fb2 = matlabFunction(yb2, 'Vars', t);
fb3 = matlabFunction(yb3, 'Vars', t);

figure
plot(tt, fb1(tt), tt, fb2(tt), tt, fb3(tt), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title("y'''' + y = 0 with y(1)=1 and different y'(1)")
legend("y(1)=1, y'(1)=-2", "y(1)=1, y'(1)=0", "y(1)=1, y'(1)=2", 'Location','best')

% (c)
cond_c1 = [y(1)== 1, y(10)==-2];
cond_c2 = [y(1)==-3, y(10)== 2];

yc1 = dsolve(eq, cond_c1);
yc2 = dsolve(eq, cond_c2);

fc1 = matlabFunction(yc1, 'Vars', t);
fc2 = matlabFunction(yc2, 'Vars', t);

figure
plot(tt, fc1(tt), tt, fc2(tt), 'LineWidth', 1.5)
grid on
xlabel('t')
ylabel('y(t)')
title("y'''' + y = 0 with boundary conditions")
legend("y(1)=1, y(10)=-2", "y(1)=-3, y(10)=2", 'Location','best')

%% Exercise 3
close all
clearvars
clc

% (a)
x = linspace(0, 2*pi, 600);
y = sin(x);

figure
plot(x, y, 'LineWidth', 1.5) 
grid on
xlabel('x')
ylabel('sin(x)')
title('Animation: moving point on y = sin(x)')
axis([0 2*pi -1.2 1.2])

hold on
hPoint = plot(x(1), y(1), 'o', 'MarkerSize', 10, 'LineWidth', 2);

for i = 1:length(x)
    set(hPoint, 'XData', x(i), 'YData', y(i));
    drawnow
end


% (b) 
% Falling object has v < 0, so |v| = -v.

g = 9.81;     
k = 0.5;      
m = 1;       

% s(0)=100 means the object starts 100 meters above the ground.
% s'(0)=0 means the initial velocity is 0.
s0  = 100;
v0  = 0;

syms t s(t)
Ds  = diff(s,t);

eq_drag = m*diff(s,t,2) + k*Ds + m*g == 0;

eq_nodrag = m*diff(s,t,2) + m*g == 0;

cond = [s(0)==s0, Ds(0)==v0];

% (i)
s_drag   = dsolve(eq_drag, cond);
s_nodrag = dsolve(eq_nodrag, cond);

f_drag   = matlabFunction(s_drag, 'Vars', t);
f_nodrag = matlabFunction(s_nodrag, 'Vars', t);

tt = linspace(0, 8, 800);

figure
plot(tt, f_drag(tt), tt, f_nodrag(tt), 'LineWidth', 1.5)
grid on
xlabel('t (seconds)')
ylabel('s(t) (meters)')
title('Position vs time: with drag and without drag')
legend('With air resistance', 'No air resistance', 'Location','best')

axis([0 8 0 110])  % time 0..8 s, height 0..110 m

% - x-axis is time (s)
% - y-axis is position/height s(t) (m)
% - Without drag, it reaches low heights faster.
% - With drag, the curve stays higher longer.


% (ii)
% "Hit the ground" means s(t)=0.
% For drag model, increasing m usually makes drag less important -> faster fall -> smaller hit time.
% For no-drag model, mass cancels out, so hit time is the same for any m.

m_list = [0.5 1 2 5]; 

t_hit_drag = zeros(size(m_list));
t_hit_nod  = zeros(size(m_list));

for j = 1:length(m_list)
    mtest = m_list(j);

    eqD = mtest*diff(s,t,2) + k*diff(s,t) + mtest*g == 0;
    eqN = mtest*diff(s,t,2) + mtest*g == 0;

    sD = dsolve(eqD, cond);
    sN = dsolve(eqN, cond);

    % Solve s(t)=0 for t (ground hit time)
    % We select a positive real solution.
    solD = vpasolve(sD == 0, t, [0 20]);
    solN = vpasolve(sN == 0, t, [0 20]);

    t_hit_drag(j) = double(solD);
    t_hit_nod(j)  = double(solN);
end

disp('Mass values m:');          disp(m_list);
disp('Hit time with drag:');     disp(t_hit_drag);
disp('Hit time without drag:');  disp(t_hit_nod);

% Written interpretation:
% - No-drag times should be (almost) identical for all m (mass cancels).
% - With drag, heavier objects usually hit earlier (drag affects them less).


% (iii)
v0_up = 15;  % upward throw

cond_up = [s(0)==s0, Ds(0)==v0_up];

s_drag_up   = dsolve(eq_drag, cond_up);
s_nodrag_up = dsolve(eq_nodrag, cond_up);

f_drag_up   = matlabFunction(s_drag_up, 'Vars', t);
f_nodrag_up = matlabFunction(s_nodrag_up, 'Vars', t);

figure
plot(tt, f_drag_up(tt), tt, f_nodrag_up(tt), 'LineWidth', 1.5)
grid on
xlabel('t (seconds)')
ylabel('s(t) (meters)')
title('Thrown upward: position vs time')
legend('With air resistance', 'No air resistance', 'Location','best')
axis([0 8 0 140])

% - At start, s(t) increases (object goes up).
% - Then it turns around and falls.
% - With air resistance, it reaches a lower maximum height and comes down differently.


% (iv)
v0_down = -15;  % downward throw

cond_down = [s(0)==s0, Ds(0)==v0_down];

s_drag_down   = dsolve(eq_drag, cond_down);
s_nodrag_down = dsolve(eq_nodrag, cond_down);

f_drag_down   = matlabFunction(s_drag_down, 'Vars', t);
f_nodrag_down = matlabFunction(s_nodrag_down, 'Vars', t);

figure
plot(tt, f_drag_down(tt), tt, f_nodrag_down(tt), 'LineWidth', 1.5)
grid on
xlabel('t (seconds)')
ylabel('s(t) (meters)')
title('Thrown downward: position vs time')
legend('With air resistance', 'No air resistance', 'Location','best')
axis([0 8 0 110])

% - The object starts moving down immediately, so it hits ground faster.


% (v)
figure
plot(tt, f_drag(tt), tt, f_nodrag(tt), 'LineWidth', 1.5)
grid on
xlabel('t (seconds)')
ylabel('s(t) (meters)')
title('Animation: falling objects (markers move along curves)')
legend('With air resistance', 'No air resistance', 'Location','best')
axis([0 8 0 110])
hold on

% Two moving markers
hDrag   = plot(tt(1), f_drag(tt(1)), 'o', 'MarkerSize', 10, 'LineWidth', 2);
hNoDrag = plot(tt(1), f_nodrag(tt(1)), 's', 'MarkerSize', 10, 'LineWidth', 2);

for i = 1:length(tt)
    set(hDrag,   'XData', tt(i), 'YData', f_drag(tt(i)));
    set(hNoDrag, 'XData', tt(i), 'YData', f_nodrag(tt(i)));
    drawnow
end