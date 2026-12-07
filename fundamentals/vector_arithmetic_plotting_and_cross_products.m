%%Exercise Set 3
% 1(b) Try creating a vector with spaces/commas
v = [1 2, 3];   % Both spaces and commas separate elements
% In practice, commas make long vectors easier to read.

% 1(c) Create a 4‑element row vector and save in x1. Then double‑click x1 in Workspace.
x1 = [10, 20, 30, 40];

% 1(d) Column vectors use semicolons; transpose turns row<->column
col_from_scratch = [1; 2; 3; 4];
row_again = transpose(col_from_scratch);  % or col_from_scratch.' (non‑conjugating)
% Note: v' is complex conjugate transpose; v.' is pure transpose (both same for real data).

% 1(e) Practice with regular vectors using a:b:c (start:step:end)
v1 = 1:10;          % 1,2,3,...,10
v2 = [1:10];        % Same as above
v3 = 1:2:9;         % 1,3,5,7,9 (step = 2)
v4 = 1:2:10;        % 1,3,5,7,9 (10 is skipped because 1+2k won't hit 10 exactly)
v5 = -23:3:0;       % -23,-20,-17,...,-2,1? (actually stops at -2; next would be +1>0)
v6 = 1000:-10:950;  % Use regular hyphen minus -, not an en‑dash
v7 = [1:5, 5:-1:0]; % 1,2,3,4,5,5,4,3,2,1,0  (concatenation of two sequences)

% Explanation of a:b:c in one line:
% "Start at a, keep adding 'step' b, stop before you would pass c."

% Now build the requested vectors carefully and store with meaningful names.

% (i) [5, 10, 15, ..., 125]
vec_i = 5:5:125;

% (ii) [125, 120, 115, ..., 5]
vec_ii = 125:-5:5;

% (iii) [-100, -99, -98, ..., -51]
vec_iii = -100:1:-51;   % or simply -100:-51

% (iv) [3.1, 3.3, 3.5, ..., 43.1]
vec_iv = 3.1:0.2:43.1;  % Check: (43.1-3.1)/0.2 = 200 steps -> 201 elements

% (v) [0, 1, 2, ..., 100, 100, 99, 98, ..., 1, 0, 1, 2, 3, ..., 49]
up_0_100   = 0:1:100;
down_100_0 = 100:-1:0;
up_1_49    = 1:1:49;
vec_v = [up_0_100, down_100_0(2:end), up_1_49]; 
% Careful: to include each element exactly once, we removed the duplicate 100 at the join.

% (vi) [0, 2, 4, ..., 62, 60, 58, ..., -4]
up_even   = 0:2:62;     % 0,2,...,62
down_even = 60:-2:-4;   % 60,58,...,-4 (start at 60 so 62 is not duplicated)
vec_vi = [up_even, down_even];

% 1(f) Sums of the six vectors above; then mean of those sums
sums = [sum(vec_i), sum(vec_ii), sum(vec_iii), sum(vec_iv), sum(vec_v), sum(vec_vi)];
f1 = sums;                 % store in f1
f2 = mean(sums);           % average of sums
% The assignment says the answer for the average is 2893.2, so your f2 should match that.
% (Small round‑off differences from floating‑point vectors are normal.)

% 1(g) linspace — equal steps by specifying the number of points
% (i) Create 0,2,4,...,100 using linspace
% To go from 0 to 100 in steps of 2, we need 51 points (because (100-0)/2 = 50 intervals).
vec_lin = linspace(0, 100, 51);
% Q: How many elements are in the vector?  -> 51 points.
% Q: Into how many parts (subintervals) is [0,100] divided? -> 50 subintervals.

% Tip to experiment: try linspace(0,10,3) and see [0,5,10] (=2 subintervals).

% (ii) What if linspace is called with only two arguments linspace(a,b)?
% A: MATLAB returns 100 points by default, i.e., linspace(a,b,100).

% (iii) Divide [3, 48] into 117 equal parts (subintervals) and get all endpoints.
% 117 equal parts means 118 endpoints. So use 118 points:
endpoints_3_48 = linspace(3, 48, 118);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 2. Vectorized math; element‑wise operations
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 2(b) Create a vector x1 and compute sin(x1).
x1 = [0, pi/6, pi/4, pi/3, pi/2];   % Example vector of angles in radians
sx1 = sin(x1);                      % Sine applied element‑wise

% 2(c) Compute sin(pi:pi:5*pi) and interpret the output
vals = sin(pi:pi:5*pi); 
% Expect very small numbers around 0 due to floating‑point rounding, e.g., 1.2246e-16.
% "e‑16" means "×10^(-16)" = a number extremely close to zero.

% 2(d) Why x1*x1 fails but x1.*x1 works:
% x1*x1 is matrix multiplication (requires sizes (1xn)*(nx1)). Our x1 is 1x5, so it fails.
% x1.*x1 does element‑wise multiplication — multiply each element with itself.
x1_squared = x1.*x1;

% 2(e) Run one line at a time; incorrect lines are commented with explanations.
x2 = [0, 1, 2, 3];
x3 = [1, 2, 3, 4];
x2_plus_1 = x2 + 1;     % Adds 1 to each element -> [1,2,3,4]

% x2*x3           % ERROR: (1x4)*(1x4) invalid for matrix multiply
x2_times_x3_ew = x2.*x3;   % Element‑wise multiply -> [0,2,6,12]

% x2^2            % ERROR: matrix power for a vector is not defined (unless square matrix)
x2_pow2_ew = x2.^2;        % Element‑wise power -> [0,1,4,9]

% 2^x2            % ERROR: scalar^vector is not defined in matrix sense; use element‑wise:
two_pow_x2 = 2.^x2;        % [1,2,4,8]

twelve_div_x3 = 12./x3;    % [12,6,4,3]

x2_div_x3 = x2./x3;        % element‑wise division -> [0, 1/2, 2/3, 3/4]

x2_minus_x3 = x2 - x3;     % [-1, -1, -1, -1]

% x2 .+ x3       % ERROR: There is no .+ operator in MATLAB; just use +
x2_plus_x3 = x2 + x3;      % [1,3,5,7]

two_times_x2 = 2*x2;       % scalar times vector works; same as .* for scalars
two_times_x2_ew = 2.*x2;   % identical result, because scalar expansion

% 2(f) Compute sin(x)/x at 10 points at once.
% Avoid division by zero: define the value at x=0 to be 1 (the well‑known limit).
x = linspace(-1, 1, 10);        % 10 points between -1 and 1
y = sin(x)./x;                  % This gives NaN at x=0. Fix next line:
y(x==0) = 1;                    % Define sin(0)/0 = 1 by continuity

% 2(g) Verify identities numerically by computing LHS-RHS (should be ~0).
% Choose 5 x‑values where tan is defined (avoid odd multiples of pi/2).
xv = [-1.1, -0.7, -0.2, 0.6, 1.0];

% (i) sin(3x) = 3 sin x – 4 sin^3 x
lhs1 = sin(3*xv);
rhs1 = 3*sin(xv) - 4*(sin(xv)).^3;
diff1 = lhs1 - rhs1;  % should be ~ zeros

% (ii) |sin(x/2)| = sqrt( (1 - cos x)/2 )
lhs2 = abs(sin(xv/2));
rhs2 = sqrt( (1 - cos(xv))/2 );
diff2 = lhs2 - rhs2;  % should be ~ zeros

% (iii) tan(3x) = (3 tan x – tan^3 x) / (1 – 3 tan^2 x)
tx = tan(xv);
lhs3 = tan(3*xv);
rhs3 = (3*tx - tx.^3) ./ (1 - 3*tx.^2);
diff3 = lhs3 - rhs3;  % should be ~ zeros (watch out for points near denominator=0)

% You can inspect diff1, diff2, diff3 — values should be extremely small (~1e-15).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 3. First look at plot (markers, lines, colors)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Understand basic usage: plot(x, y, 'LineSpec')
x1 = [-3, -1, 0, 1, 3];
y1 = [7, 3, 7, 3, 7];
figure; plot(x1, y1, '*');              % star markers only
figure; plot(x1, y1, 'o');              % circle markers only
figure; plot(x1, y1);                   % default blue line
figure; plot(x1, y1, 'r');              % red line
figure; plot(x1, y1, 'b');              % blue line
figure; plot(x1, y1, '--');             % dashed line
figure; plot(x1, y1, 'ro');             % red circles (markers only; no connecting line)

x2 = -5:0.5:5;
y2 = sin(x2);
figure; plot(x2, y2, 'o');              % sine values as points
figure; plot(x2, y2);                   % sine as a line through those points

% Your explanation in simple words:
% - plot(x,y,'o') means: place a marker at each (x,y) point (no lines).
% - plot(x,y) means: connect the (x,y) points in order with a line.
% - The third argument (like 'r', '--', 'ro') sets color/line style/markers (LineSpec).

% (i) Plot (0,5), (1,4), (2,3) as red circles. Then connect with lines.
figure; plot([0,1,2], [5,4,3], 'ro');           % red circles
hold on; plot([0,1,2], [5,4,3], 'r-'); hold off % same data, connected with red line
% Alternative in one go: plot([0,1,2],[5,4,3],'r-o')

% (ii) Blue line between points (−2,3) and (5,6)
figure; plot([-2, 5], [3, 6], 'b-'); grid on

% (iii) Make the sine curve smooth by using smaller step
x_dense = -5:0.001:5;
y_dense = sin(x_dense);
figure; plot(x_dense, y_dense); grid on
% Using a very small step makes the curve look smooth (not jagged).

% (b) Other LineSpec options (quick reference inside comments):
% Colors: 'b' blue, 'g' green, 'r' red, 'c' cyan, 'm' magenta, 'y' yellow, 'k' black
% Line styles: '-' solid, '--' dashed, ':' dotted, '-.' dash‑dot
% Markers: 'o' circle, '+' plus, '*' star, '.' point, 'x' x‑mark, 's' square, 'd' diamond,
%          '^' up‑triangle, 'v' down‑triangle, '>' right‑triangle, '<' left‑triangle,
%          'p' pentagram, 'h' hexagram
% Example combo: 'k--^' = black dashed line with triangle markers.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 4. More plotting: figure, hold on/off, labels, legend
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% (a) Plot f(x)=x^2 on [-3.2,3.2] with two different spacings in the SAME figure
x_coarse = -3.2:0.8:3.2;
x_fine   = -3.2:0.1:3.2;
f = @(x) x.^2;

figure;
plot(x_coarse, f(x_coarse), 'ro-'); hold on
plot(x_fine,   f(x_fine),   'b-');  % add second plot to same figure
xlabel('x'); ylabel('f(x) = x^2'); title('Parabola with coarse vs. fine sampling');
legend('step = 0.8','step = 0.1'); grid on; hold off

% (b) Plot sin(x), sin(2x), sin(3x) together (smooth curves), with labels & legend
x = linspace(-2*pi, 2*pi, 500);  % many points -> smooth curves
figure;
plot(x, sin(x),   'r-'); hold on
plot(x, sin(2*x), 'g-');
plot(x, sin(3*x), 'b-');
xlabel('x (radians)'); ylabel('value');
title('sin(x), sin(2x), sin(3x)');
legend('sin(x)','sin(2x)','sin(3x)'); grid on; hold off

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 5. Mathematical (3D) vectors: u = i+2j+3k, v = -2i-3j+k
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

u = [1, 2, 3];
v = [-2, -3, 1];

% (a) Sum, difference, and 2u-3v
u_plus_v   = u + v;
u_minus_v  = u - v;
comb       = 2*u - 3*v;

% (b) Magnitudes (norms). Note: length(u) returns number of elements (3), not the norm.
norm_u = norm(u);
norm_v = norm(v);

% (c) Unit vectors in the same directions (divide by lengths)
u_unit = u / norm_u;
v_unit = v / norm_v;
% Expected (approx):
% u_unit ≈ [0.27, 0.53, 0.80], v_unit ≈ [-0.53, -0.80, 0.27]

% (d) Dot product and angle between them in degrees
dp = dot(u, v);
theta_deg = rad2deg(acos( dp / (norm_u*norm_v) )); % ≈ 111 degrees

% (e) Cross products u×v and v×u
u_cross_v = cross(u, v);
v_cross_u = cross(v, u);      % should be the negative of u_cross_v

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 6. Plotting 3D vectors with quiver3
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% quiver3(x, y, z, u, v, w) draws an arrow (vector) that STARTS at (x,y,z) and
% has components (u,v,w). 'AutoScale','off' keeps true lengths.
orig = [0, 0, 0];    % choose a common starting point
figure; 
quiver3(orig(1), orig(2), orig(3), u(1), u(2), u(3), 'AutoScale', 'off'); hold on
quiver3(orig(1), orig(2), orig(3), v(1), v(2), v(3), 'AutoScale', 'off');
quiver3(orig(1), orig(2), orig(3), u_cross_v(1), u_cross_v(2), u_cross_v(3), 'AutoScale', 'off');
quiver3(orig(1), orig(2), orig(3), v_cross_u(1), v_cross_u(2), v_cross_u(3), 'AutoScale', 'off');

% Make it easier to see
axis([-4, 4, -4, 4, -4, 4]); grid on; view(3);
xlabel('x'); ylabel('y'); zlabel('z'); title('Vectors u, v, u×v, v×u from the same origin');
legend('u','v','u×v','v×u');

% (Bonus) Add coordinate axes using plot3
plot3([-4,4],[0,0],[0,0],'k-');   % x‑axis
plot3([0,0],[-4,4],[0,0],'k-');   % y‑axis
plot3([0,0],[0,0],[-4,4],'k-');   % z‑axis
hold off

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 7. Debugging with error messages
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% (a) This code fails:
% f(x) = x^2
% fplot(f(x))
% Why? In MATLAB, that first line is not valid syntax in a script. Also, fplot needs a
% function handle. Correct version:
f = @(x) x.^2;          % function handle; note the dot for element‑wise power
figure; fplot(f); grid on; title('Parabola y = x^2 with fplot');
% F5 runs the whole file; F9 runs the current selection/line. The error wording can differ.
% Typical error you would see: "Invalid expression. Check for missing multiplication operator"
% referring to "f(x) = x^2". The fix is to create a function handle as above.

% (b) This code fails:
% x = [1, 2, 2, 3, 1.5, 0, 1];
% y = [0, 0, 3, 3, 4, 3, 3, 0];
% plot(x, y)
% Error message points out: "Vectors must be the same length."
% Fix by making x also 8 elements, matching y:
x = [1, 2, 2, 3, 1.5, 0, 1, 1];
y = [0, 0, 3, 3, 4, 3, 3, 0];
figure; plot(x, y, 'k-'); axis equal; grid on; title('A nice arrow');

% (c) This compiles but plots the wrong thing:
% x = -5:0.1:5;
% y = x.^2;
% plot(y, 'k')
% Problem: plot(y) draws y versus its index (1,2,3,...), not versus x.
% Correct:
x = -5:0.1:5;
y = x.^2;
figure; plot(x, y, 'k-'); grid on; title('Correct: y vs. x, not y vs. index');
% Explanation of the wrong plot: It showed the values of y on the vertical axis
% against points 1,2,3,... on the horizontal axis, which distorts the parabola.

% End of file — great job! 🎉
