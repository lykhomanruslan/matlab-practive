%% Exercise Set 4 
% Exercise 1 

clearvars
close all
clc 

i = 1:60;
terms_a = 500 * (1 + (i/12) * 0.03);
S1a_num = sum(terms_a);
fprintf('(1a) Numerical sum = %.10f\n', S1a_num);
% Expected numerical value ≈ 32287.5

% Symbolic check (exact math). Requires Symbolic Math Toolbox.
try
    syms i_sym
    S1a_sym = symsum( 500 * (1 + (i_sym/12) * 0.03), i_sym, 1, 60 );
    S1a_sym_simplified = vpa(S1a_sym);
    fprintf('(1a) Symbolic sum  = %.10f\n\n', S1a_sym_simplified);
catch
    fprintf('(1a) Symbolic check skipped (Symbolic Math Toolbox not available).\n\n');
end

% (b) 500 * sum_{i=1}^{60} ( 1.03^(i/12) )
i = 1:60;
terms_b = 500 * (1.03).^(i/12);
S1b_num = sum(terms_b);
fprintf('(1b) Numerical sum = %.10f\n', S1b_num);
% Expected numerical value ≈ 32370.11800737

try
    syms i_sym
    S1b_sym = symsum( 500 * (103/100)^(i_sym/12), i_sym, 1, 60 );  % exact 1.03 as 103/100
    fprintf('(1b) Symbolic sum  = %.10f\n\n', vpa(S1b_sym));
catch
    fprintf('(1b) Symbolic check skipped.\n\n');
end

% (c) sum_{i=0}^{4} ( ( sum_{j=1}^{12} 500*(1 + (j/12)*0.03) ) * 1.03^i )
j = 1:12;
inner_c = sum( 500 * (1 + (j/12) * 0.03) );    % inner 12-month sum
i = 0:4;
S1c_num = sum( inner_c * (1.03).^i );
fprintf('(1c) Numerical sum = %.10f\n', S1c_num);
% Expected numerical value ≈ 32372.455601475

try
    syms i_sym j_sym
    inner_c_sym = symsum( 500 * (1 + (j_sym/12) * 0.03), j_sym, 1, 12 );
    S1c_sym = symsum( inner_c_sym * (103/100)^i_sym, i_sym, 0, 4 );
    fprintf('(1c) Symbolic sum  = %.10f\n\n', vpa(S1c_sym));
catch
    fprintf('(1c) Symbolic check skipped.\n\n');
end

% (d) sum_{i=1}^{12} [ 500*(1 + (i/12)*0.03) * ( sum_{j=0}^{4} 1.03^j ) ]
i = 1:12;
inner_d = sum( (1.03).^(0:4) );                   % geometric inner sum
S1d_num = sum( 500 * (1 + (i/12) * 0.03) * inner_d );
fprintf('(1d) Numerical sum = %.10f\n', S1d_num);
% Expected numerical value ≈ 32372.455601475 (same as in (1c))

try
    syms i_sym j_sym
    inner_d_sym = symsum( (103/100)^j_sym, j_sym, 0, 4 );
    S1d_sym = symsum( 500*(1 + (i_sym/12)*0.03) * inner_d_sym, i_sym, 1, 12 );
    fprintf('(1d) Symbolic sum  = %.10f\n\n', vpa(S1d_sym));
catch
    fprintf('(1d) Symbolic check skipped.\n\n');
end


%% Exercise 2 – Small tasks with @-functions, geometric sum, diff/int
% (a) Two-variable @-function f(x,y) = x*y − 2/x, and evaluate at (1,2), (2,3), (3,4).
f2 = @(x,y) x.*y - 2./x;     % Use element-wise ops so vectors work
vals_2a = f2([1 2 3], [2 3 4]);    % one command, vectorized
fprintf('(2a) f(1,2), f(2,3), f(3,4) = [%g  %g  %g]\n', vals_2a);

% (b) Geometric sum 1 + (1/3) + (1/3)^2 + ... + (1/3)^10
k = 0:10;
terms_geom = (1/3).^k;           % build each term
S2b_num = sum(terms_geom);       % numerical
% Closed-form check: (1 - r^(n+1)) / (1 - r), here r = 1/3, n = 10
S2b_formula = (1 - (1/3)^(10+1)) / (1 - 1/3);
fprintf('(2b) Numerical = %.15f,  Formula = %.15f,  Difference = %.3e\n', ...
        S2b_num, S2b_formula, abs(S2b_num - S2b_formula));
% Expected value ≈ 1.499991532456096

% (c) Use symbolic diff to differentiate f(x)=x^2 and g(x)=e^{-x}.
try
    syms x
    f_sym = x^2;
    g_sym = exp(-x);
    Df = diff(f_sym, x);   % -> 2*x
    Dg = diff(g_sym, x);   % -> -exp(-x)
    fprintf('(2c) d/dx x^2 = %s,    d/dx e^{-x} = %s\n', string(Df), string(Dg));
catch
    fprintf('(2c) diff skipped (Symbolic Math Toolbox not available).\n');
end

% (d) Use symbolic int to get the *indefinite* integrals (integral functions).
% Shortcoming: MATLAB returns ONE antiderivative (no “+ C”). The constant of
% integration is not shown.
try
    F = int(f_sym, x);   % ∫ x^2 dx = x^3/3
    G = int(g_sym, x);   % ∫ e^{-x} dx = -e^{-x}
    fprintf(['(2d) ∫x^2 dx = %s;   ∫e^{-x} dx = %s\n' ...
             'Shortcoming: Missing “+ C” (constant of integration).\n'], ...
            string(F), string(G));
catch
    fprintf('(2d) int skipped.\n');
end

% (e) Compute definite integrals ∫_0^1 x^2 dx and ∫_0^∞ e^{-x} dx.
try
    I1 = int(x^2, x, 0, 1);        % exact 1/3
    I2 = int(exp(-x), x, 0, inf);  % exact 1
    fprintf('(2e) ∫_0^1 x^2 dx = %s ≈ %.10f\n', string(I1), double(I1));
    fprintf('(2e) ∫_0^∞ e^{-x} dx = %s ≈ %.10f\n\n', string(I2), double(I2));
catch
    fprintf('(2e) definite integrals skipped.\n\n');
end


%% Exercise 3 – Numerical (@) vs symbolic functions
% (a) Create a numerical function f(x)=e^x and evaluate at x=-1.
f = @(x) exp(x);
val_num = f(-1);
fprintf('(3a) f(-1) [numerical] = %.15f\n', val_num);

% (b) Create a symbolic function g(x)=e^x, evaluate at x=-1, and compare.
% Hint: Symbolic result is exact (exp(-1)), numeric shows a decimal.
try
    syms x
    g(x) = exp(x);
    val_sym_exact = g(-1);       % shows exp(-1)
    val_sym = double(val_sym_exact); % numeric version
    fprintf('(3b) g(-1) [symbolic exact] = %s,  numeric ≈ %.15f\n', ...
            string(val_sym_exact), val_sym);
    % NOTE for the report: In Workspace, numeric values show doubles;
    % symbolic values show "sym" objects storing exact expressions.
catch
    fprintf('(3b) Symbolic function skipped.\n');
end

% (c) Variable names used inside @(x) are NOT stored in Workspace.
% You can reuse 'x' afterward freely.
x = 3;  % plain numeric variable
a = 4;
fprintf('(3c) f(x) with x=3  -> %.15f\n', f(x));
fprintf('(3c) f(a) with a=4  -> %.15f\n', f(a));
% Explanation: The @(x) defines a *local name* for the input; after the
% function is created, that name no longer matters outside the function.

% (d) Numerical functions accept vectors, but you must use element-wise ops.
h = @(t) t.^2;        % .^ so that it works on vectors
t_vals = 1:10;
h_vals = h(t_vals);   % [1 4 9 ... 100]
fprintf('(3d) h(1:10) = '); disp(h_vals);

% Symbolic functions can also take a vector directly (no element-wise change
% needed in the *call*), but internally symbolic still handles element-wise.
try
    syms t
    hs(t) = t.^2;
    hs_vals = hs(1:10);
    fprintf('(3d) symbolic hs(1:10) = '); disp(double(hs_vals));
catch
    fprintf('(3d) Symbolic vector evaluation skipped.\n');
end

% (e) Plot f(x)=x^2 with fplot on [-2,2] and g(x)=(x+1)^2-1 with plot (not fplot).
% We ensure g is smooth (non-jagged) by sampling densely with linspace.
figure; hold on; grid on;
fplot(@(x) x.^2, [-2, 2], 'LineWidth', 1.5);   % smooth automatic sampling
xx = linspace(-2, 2, 400);
gg = (xx + 1).^2 - 1;
plot(xx, gg, 'LineWidth', 1.5);                % dense sampling avoids jaggedness
legend('f(x)=x^2 (fplot)', 'g(x)=(x+1)^2-1 (plot)', 'Location','northwest');
title('Exercise 3(e): Two ways to plot numerical functions');
xlabel('x'); ylabel('y'); hold off;


%% Exercise 4 – Speed (tic/toc) and numeric root-finding
% (a) Measure time for numeric vs symbolic evaluations of
%     f(x) = x^2 + 3*sin(4x) - exp(-x)  at x=1,2,...,1000.
xs = 1:1000;
f_eval = @(x) x.^2 + 3*sin(4*x) - exp(-x);

tic;
vals_num = f_eval(xs);        % vectorized numeric evaluation
t_num = toc;

% Symbolic version (requires toolbox). We still convert to double to keep
% the evaluation comparable.
try
    syms x
    f_sym(x) = x.^2 + 3*sin(4*x) - exp(-x);
    tic;
    vals_sym = double(f_sym(xs));
    t_sym = toc;
    ratio = t_sym / t_num;
    fprintf('(4a) Time numeric = %.6f s;  symbolic = %.6f s;  ratio ≈ %.2f× slower\n', ...
            t_num, t_sym, ratio);
    % Comment (answer): Symbolic is typically much slower (often 10–100×),
    % because it manipulates exact expressions before converting to numbers.
catch
    fprintf(['(4a) Symbolic timing skipped. Numeric time = %.6f s.\n' ...
             'Comment: Symbolic evaluation is usually significantly slower.\n'], t_num);
end

% (b) Find all solutions of cos(x) = 1/sqrt(2) in [0, 2*pi) numerically with fzero.
% Idea: solve cos(x) - 1/sqrt(2) = 0, starting from two guesses near the roots.
eqn = @(x) cos(x) - 1/sqrt(2);
guesses = [0.5, 5.5];    % near pi/4≈0.785 and 7*pi/4≈5.498
roots_found = arrayfun(@(g) fzero(eqn, g), guesses);
% Keep roots in [0, 2*pi)
roots_found = mod(roots_found, 2*pi);
roots_found = sort(roots_found);
fprintf('(4b) Roots in [0,2π): x ≈ [%.10f,  %.10f]\n', roots_found(1), roots_found(2));
% Expected: pi/4 ≈ 0.7853981634 and 7*pi/4 ≈ 5.497787144.


%% Exercise 5 – Trapezoidal rule error for ∫_0^1 cos(x) dx
% Definition:
%   With points x_j = (j-1)/n, j=1..n+1 (i.e., n subintervals of width 1/n),
%   the trapezoid approximation is
%      s_n = sum_{i=1..n} (x_{i+1}-x_i) * (y_{i+1}+y_i)/2,  y_i = f(x_i)
% Here f(x)=cos(x), exact I = sin(1).
f = @(x) cos(x);
I_exact = sin(1);
Ns = [20 40 60 80 100];
fprintf('\n(5) n\t |I - s_n| (error)\t\t s_n\n');
for n = Ns
    x = linspace(0, 1, n+1);     % n subintervals => n+1 nodes
    y = f(x);
    dx = 1/n;
    s_n = sum( dx * (y(1:end-1) + y(2:end)) / 2 );
    err = abs(I_exact - s_n);
    fprintf('%3d\t %.12e\t %.10f\n', n, err, s_n);
end
% Expected errors (approx):
%  n=20: 1.753137600387644e-04
%  n=40: 4.382707032601907e-05
%  n=60: 1.947858519757428e-05
%  n=80: 1.095668198103361e-05
%  n=100:7.012269893857948e-06


%% Exercise 6 – Linear regression line (least squares) for (x,y) data
% Data:
x = [-10, -17,  -4,  -7,  -5,  -6,  -11];
y = [105, 163,  43,  69,  48,  56,  115];

% (a) Save to vectors – already done above as x and y.

% (b) Plot the data:
figure; hold on; grid on;
plot(x, y, 'o', 'MarkerSize', 7, 'LineWidth', 1.2);
xlabel('x (last week''s median temperature, °C)');
ylabel('y (weekly slipper orders)');
title('Exercise 6: Orders vs Temperature');

% (c) Compute least-squares line y = a*x + b using given formulas.
n = numel(x);
Sx   = sum(x);
Sy   = sum(y);
Sxy  = sum(x.*y) - (1/n) * Sx * Sy;
Sxx  = sum(x.^2) - (1/n) * Sx^2;
a    = Sxy / Sxx;                 % slope
xbar = mean(x);
ybar = mean(y);
b    = ybar - a*xbar;             % intercept

% Print coefficients and show a fitted line
fprintf('\n(6) Regression coefficients: a (slope) = %.12f,  b (intercept) = %.12f\n', a, b);
% Expected (approx): a ≈ -9.717136150235, b ≈ 2.281690140845

xx = linspace(min(x), max(x), 100);
yy = a*xx + b;
plot(xx, yy, 'LineWidth', 1.5);
legend('Observed data', sprintf('Fit: y = %.4f x %+.4f', a, b), 'Location', 'best');

% (d) Add title/labels/legend – already done (see above). Use axis to adjust view, e.g.:
axis([min(x)-1, max(x)+1, min(y)-10, max(y)+10]);

% END OF SCRIPT
