%% Exercise 1
close all
clearvars
clc

%% (a) 
x = -5:0.25:5;
y = -5:0.25:5;

[X, Y] = meshgrid(x, y);

F = 2*X + 3*Y + 1;

figure
surf(X, Y, F)
xlabel('x')
ylabel('y')
zlabel('f(x,y) = 2x + 3y + 1')
title('Surface of f(x,y) = 2x + 3y + 1')

axis([-5 5 -5 5 min(F(:)) max(F(:))])

%% (b) 

x = -3:0.1:3;
y = -2:0.1:2;

[X, Y] = meshgrid(x, y);

F = X .* Y .* exp(-X.^2 - Y.^2);

figure
mesh(X, Y, F)
xlabel('x')
ylabel('y')
zlabel('f(x,y) = x y e^{-x^2 - y^2}')
title('Surface of f(x,y) = x y e^{-x^2 - y^2}')
axis([-3 3 -2 2 min(F(:)) max(F(:))])

%% (c)
% - mesh : draws only a wireframe grid
% - surf : draws filled coloured faces

%% (d.i)

[X, Y] = meshgrid(1:5, 1:3);

figure
plot(X, Y, 'ro')
hold on
plot(X(2, 4), Y(2, 4), 'kp')

% X = [1 2 3 4 5
%      1 2 3 4 5
%      1 2 3 4 5]    (3x5)
% Y = [1 1 1 1 1
%      2 2 2 2 2
%      3 3 3 3 3]    (3x5)
%
% plot(X,Y,'ro') uses each pair (X(i,j), Y(i,j)) as a point.
% We get red circles at all integer points (1..5, 1..3).
% plot(X(2,4),Y(2,4),'kp') marks the single point with indices (row 2, col 4),
% which is the point (x=4, y=2), with a black pentagram marker.

%% (d.ii)

[X, Y] = meshgrid(1:5, 1:3);

Z = X - Y + 1;

figure
plot3(X, Y, Z, 'ro')
hold on
plot3(X(2, 4), Y(2, 4), Z(2, 4), 'kp')

% - X, Y, Z are all 3x5 matrices.
% - For each index pair (i,j) we have a 3D point
% ( X(i,j), Y(i,j), Z(i,j) ).
% plot3(X,Y,Z,'ro') draws these fifteen points in 3D.
% plot3(X(2,4),Y(2,4),Z(2,4),'kp') highlights the specific point
% (x=4, y=2, z=3), because Z(2,4) = 4 - 2 + 1 = 3.

%% (d.iii)

% mesh(X,Y,Z) expects three matrices of the same size.
% - X and Y contain the x- and y-coordinates for each grid point.
% - Z contains the height (function value) at each grid point.

%% Exercise 2
close all
clearvars
clc

%% (b)
a = 3
a = a - 1

%% (c)
a = input('Enter a number greater than 1: ');

while a <= 1000000
    a = a^2;
end

fprintf('Final value that exceeds one million: %.0f\n', a);

%% (d)
a = 1

while a <= 1000000
    a = a^2;
end

%% Exercise 3
close all
clearvars
clc

%% (a)
q = input('Enter the common ratio q: ');
n = input('Enter a non-negative integer n: ');

k = 0;
term = q^0;        
geom_sum = 0;

while k <= n
    geom_sum = geom_sum + term;
    k = k + 1;                   
    term = q^k;                 
end

fprintf('Geometric sum using while-loop: %.6f\n', geom_sum);

%% (b)
q = input('Enter the common ratio q: ');
n = input('Enter a non-negative integer n: ');

k_vec = 0:n;         

terms_vec = q.^k_vec;

geom_sum_vec = sum(terms_vec);

fprintf('Geometric sum using vectors: %.6f\n', geom_sum_vec);

%% Exercise 4
close all
clearvars
clc

%% (a)
data = readmatrix('MES3E4.xlsx', 'Range', 'C3:D12');

x = data(:,1);
y = data(:,2);

figure
plot(x, y, 'bo', 'MarkerFaceColor', 'b')
grid on
xlabel('x')
ylabel('y')
title('Measurement points from MES3E4')
hold on

% (b)
a = -0.7; 
b = -1.5;

y_line = a*x + b;

plot(x, y_line, 'r-','LineWidth',1.5)

% (d i)
y_fit = a*x + b;
plot(x, y_fit, 'rx', 'MarkerSize', 8)

% (d ii)
% Residuals, vertical distances from each point to the line.  
% Positive point is above the line, negative - below.
diffs = y_fit - y;

% (d iii)
abs_diffs = abs(diffs);
sum_errors = sum(abs_diffs);

% (d iv) 
% Otherwise positive and negative errors would cancel each other out.  

%% (e i-iii)
a_orig = -0.7;
b_orig = -1.5;

step = 0.1;

a_candidates = a_orig-1:step:a_orig+1;
sum_for_a = zeros(size(a_candidates));

for k = 1:length(a_candidates)
    a_test = a_candidates(k);
    y_test = a_test*x + b_orig;      
    sum_for_a(k) = sum(abs(y_test - y));  
end

[sum_min_a, idx_best_a] = min(sum_for_a);
a_opt = a_candidates(idx_best_a);

fprintf('Original a = %.2f,  improved a = %.2f\n', a_orig, a_opt);
fprintf('Sum of errors after optimizing a: %.4f\n', sum_min_a);

% (e iv)
b_candidates = b_orig-1 : step : b_orig+1;
sum_for_b = zeros(size(b_candidates));

for k = 1:length(b_candidates)
    b_test = b_candidates(k);
    y_test = a_opt*x + b_test;   
    sum_for_b(k) = sum(abs(y_test - y));
end

[sum_min_b, idx_best_b] = min(sum_for_b);
b_opt = b_candidates(idx_best_b);

fprintf('Original b = %.2f,  improved b = %.2f\n', b_orig, b_opt);
fprintf('Sum of errors after optimizing both: %.4f\n', sum_min_b);

% (e v)
y_orig = a_orig*x + b_orig;
y_opt = a_opt*x + b_opt;

figure
plot(x, y, 'ko', 'MarkerFaceColor', 'k');
hold on
grid on
plot(x, y_orig, 'b-', 'LineWidth', 1.5);
plot(x, y_opt,  'r-', 'LineWidth', 1.5);
xlabel('x')
ylabel('y')
title('Original vs improved line of best fit')
legend('Measured points','Original line','Improved line','Location','best')

%% Exercise 5
close all
clearvars
clc

a = input('Enter a number greater than 1: ');

while true
    a = a^2;

    if a > 1000000
        break  
    end
end

fprintf('Final value that exceeds one million: %.0f\n', a);