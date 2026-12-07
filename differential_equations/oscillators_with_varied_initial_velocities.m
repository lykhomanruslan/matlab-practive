% Exercise 6
close all
clearvars
clc

k = 101;      % N/m
m = 1;        % kg
c = 2;        % kg/s

% Time vector
t = linspace(0, 10, 2000);

% Frequencies
w0 = sqrt(k/m);          % undamped angular frequency
gamma = c/(2*m);         % damping factor
wd = sqrt(w0^2 - gamma^2); % underdamped angular frequency

% Initial position
x0 = 1;

% x'' + (k/m)x = 0
v0_und = 0;
x_und = x0*cos(w0*t) + (v0_und/w0)*sin(w0*t);

% x'' + (c/m)x' + (k/m)x = 0
% x(t)=exp(-gamma t)*(C1 cos(wd t) + C2 sin(wd t))
% From x(0)=x0 -> C1 = x0
% From x'(0)=v0 -> v0 = -gamma*C1 + wd*C2  => C2 = (v0 + gamma*C1)/wd

v0_list = [0, 4, -6];
x_ud = zeros(length(v0_list), length(t));

for i = 1:length(v0_list)
    v0 = v0_list(i);
    C1 = x0;
    C2 = (v0 + gamma*C1)/wd;
    x_ud(i,:) = exp(-gamma*t).*(C1*cos(wd*t) + C2*sin(wd*t));
end

figure
plot(t, x_und, 'LineWidth', 1.5); hold on
plot(t, x_ud(1,:), 'LineWidth', 1.5);
plot(t, x_ud(2,:), 'LineWidth', 1.5);
plot(t, x_ud(3,:), 'LineWidth', 1.5);
grid on
xlabel('t (s)')
ylabel('x(t)')
title('Undamped vs Underdamped Oscillation (different initial velocities)')
