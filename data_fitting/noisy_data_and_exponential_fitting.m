% Exercise Set x
% Exercise 1
close all
clearvars
clc

% a) 5x3 matrix with random integers in [-2, 9]
A = randi([-2, 9], 5, 3);

% b) Extract 2nd column to b; set A(2,3) = -5
b = A(:, 2);
A(2, 3) = -5;

% c) Rearrange *columns* of A in one extraction to form B
% (example order: 3rd, 1st, 2nd)
B = A(:, [3 1 2]);

% d) Rearrange *rows* of A in one extraction to form C
% (example order: 5th, 1st, 3rd, 2nd, 4th)
C = A([5 1 3 2 4], :);

% e) Row and column sums for A, B, C
rowSums_A = sum(A, 2);   % 5x1 vector (sum across columns)
colSums_A = sum(A, 1);   % 1x3 vector (sum across rows/columns)

rowSums_B = sum(B, 2);
colSums_B = sum(B, 1);

rowSums_C = sum(C, 2);
colSums_C = sum(C, 1);

total_from_row_A = sum(rowSums_A);
total_from_col_A = sum(colSums_A);

total_from_row_B = sum(rowSums_B);
total_from_col_B = sum(colSums_B);

total_from_row_C = sum(rowSums_C);
total_from_col_C = sum(colSums_C);

% Comment answer for (f):
% All six totals are equal. Each equals sum(A(:)).
% Interpretation: Row sums and column sums are just two ways of grouping the
% same elements; and permuting rows/columns (to get B and C) does not change
% the set of elements. Therefore, all grand totals must be identical.

%% Exercise 2
close all
clearvars
clc

% (a) Form matrix D with 50 rows and 30 columns, integers from -2 to 9
D = randi([-2, 9], 50, 30);

% Use find to locate elements > 4
indices = find(D > 4);

% How many such elements exist
countGreaterThan4 = length(indices);

% (b) Compare length, size, and numel
% Example matrix X
X = randi(10, 4, 7); % 4 rows, 7 columns

lenX = length(X);     % Returns the longest dimension (in this case: 7)
sizeX = size(X);      % Returns the dimensions as a vector [4 7]
numelX = numel(X);    % Returns total number of elements (4*7 = 28)

% Finally, store the number of columns in matrix A from Exercise 1
% (assuming matrix A is still in memory, otherwise define A again)
s = size(A, 2);       % number of columns in A

%% Exercise 3
close all
clearvars
clc

% (b)
log(2*3) == log(2) + log(3);    
%log(2 + 3) == log(2) + log(3);   
%cos(pi/2) == 0;                     
r3 = r3_val == 0;             

% (c)
tol = 1e-12;
r3_fixed = abs(cos(pi/2)) < tol;     

% (d)
x = linspace(-2*pi, 2*pi, 2000);
tol = 1e-10;

% (i) sin(3x) = 3 sin x - 4 sin^3 x
lhs_i = sin(3*x);
rhs_i = 3*sin(x) - 4*(sin(x)).^3;
ok_i  = abs(lhs_i - rhs_i) < tol;      
all_i = all(ok_i);                     

% (ii) |sin(x/2)| = sqrt((1 - cos x)/2)
lhs_ii = abs(sin(x/2));
rhs_ii = sqrt( (1 - cos(x))/2 );
ok_ii  = abs(lhs_ii - rhs_ii) < tol;
all_ii = all(ok_ii);

% (iii) tan(3x) = (3 tan x - tan^3 x) / (1 - 3 tan^2 x)
tx = tan(x);
den = 1 - 3*tx.^2;
mask = (abs(cos(x)) > 1e-10) & (abs(den) > 1e-10);

lhs_iii = tan(3*x);
rhs_iii = (3*tx - tx.^3) ./ den;

ok_iii = false(size(x));
ok_iii(mask) = abs(lhs_iii(mask) - rhs_iii(mask)) < 1e-10;
all_iii = all(ok_iii(mask));

%% Exercise 4
close all
clearvars
clc

% Recreate A from Exercise 1 (so this section runs independently)
A = randi([-2, 9], 5, 3);
A(2,3) = -5;   % same modification as before

%% (b) Examine logical expressions

% abs(A) == 2
expr1 = abs(A) == 2;     % TRUE where the absolute value is 2, FALSE elsewhere

% A > 6
expr2 = A > 6;           % TRUE where elements are greater than 6

% A(A > 6) = 100
A_mod = A;               % make a copy to show modification
A_mod(A_mod > 6) = 100;  % replace all elements greater than 6 with 100

%% (c) Repeat Exercise 2(a) but using logical values instead of find()
% Matrix D with 50 rows and 30 columns
D = randi([-2, 9], 50, 30);

% Count how many elements are greater than 4 using logical values
logicalMask = (D > 4);    % produces TRUE where values > 4
count_gt4 = sum(logicalMask(:));   % sum TRUE values → number of matches

%% Exercise 5
close all
clearvars
clc

% (a) x in [0,10] with step 0.1
x = 0:0.1:10;

% (b) random r with same length as x, uniformly in [-0.5, 0.5]
% Using size(x) ensures this still works even if x is modified later.
r = rand(size(x)) - 0.5;    % in [-0.5, 0.5]

% (c) y1a = r + 0
y1a = r + 0;

% (d) plot (x, y1a) with markers (no line)
figure('Name','Task 5d–e'); hold on; grid on; box on
plot(x, y1a, 'o', 'MarkerSize', 4, 'LineStyle','none')
xlabel('x'); ylabel('y'); title('Noise around y = 0')

% (e) add horizontal line y1b = 0 using plot, spanning current x-range
xspan = [min(x) max(x)];
plot(xspan, [0 0], 'LineWidth', 1.5)
legend('points (x, y1a)', 'y = 0', 'Location','best')

% (f) set b = 2 and (g) y2a = r + b; plot in SAME figure (new figure for 5g–h)
b = 2;
y2a = r + b;

figure('Name','Task 5g–h'); hold on; grid on; box on
plot(x, y2a, '.', 'MarkerSize', 10, 'LineStyle','none')
xlabel('x'); ylabel('y'); title('Noise around y = b')

% (h) add horizontal line y2b = b across x-range using plot
plot([min(x) max(x)], [b b], 'LineWidth', 1.5)
legend('points (x, y2a)', 'y = b', 'Location','best')

% (i) set a = 0.7 and (j) y3a = r + a*x + b; plot in SAME figure (new figure for 5j–k)
a = 0.7;
y3a = r + a*x + b;

figure('Name','Task 5j–k'); hold on; grid on; box on
plot(x, y3a, 'o', 'MarkerSize', 4, 'LineStyle','none')
xlabel('x'); ylabel('y'); title('Noisy data and fitted line')

% (k) plot the line y3b = a*x + b in the same figure
y3b = a*x + b;
plot(x, y3b, 'LineWidth', 1.5)
legend('points (x, y3a)', 'line y = a x + b', 'Location','best')

%% Exercise 6  — Exponential fit by trial & error
close all
clearvars
clc

% (a) Read data [ t   A ] from Excel (file should be in the same folder)
fname = 'MES1E6.xlsx';
T = readmatrix(fname, 'Range', 'B1:M2').';              % if decimals are commas, use: readmatrix(fname,'DecimalSeparator',',');
t = T(:,1);
A = T(:,2);

% (b) Scatter plot: markers only (no connecting line)
figure('Name','Exercise 6'); hold on; grid on; box on
plot(t, A, 'o', 'MarkerSize', 5, 'LineStyle','none', 'DisplayName','measured data')
xlabel('t'); ylabel('A(t)'); title('Measured data and trial exponential curve')

% Make sure we know the plotting domain regardless of data order
tmin = floor(min(t));   % use ceil/floor so the curve spans a clean full range
tmax = ceil(max(t));
t_fit = linspace(tmin, tmax, 1000);  % smooth curve, even if measurements change

% (c) & (d) Trial-and-error parameters — change these and re-run Section
A0     = 0.5;     % <--- tweak this
lambda = 0.1; % <--- tweak this

% Draw the trial curve (smooth, over correct range)
A_trial = A0 * exp(-lambda * t_fit);
plot(t_fit, A_trial, 'LineWidth', 1.8, 'DisplayName', sprintf('A_0 e^{-\\lambda t}  (A_0=%.3g, \\lambda=%.3g)',A0,lambda))
