%% Exercise Set 3 
% Exercise 1 

clearvars
close all
clc 

v = [1, 2, 3];
x1 = [1, 2, 3, 4];
col_vector = [1; 2; 3; 4];

% 2 ways 
v_row = [1, 2, 3];
v_col = transpose(v_row);

v1 = 1:10;          
v2 = [1:10];        
v3 = 1:2:9;         
v4 = 1:2:10;        
v5 = -23:3:0;       
v6 = 1000:-10:950;  
v7 = [1:5, 5:-1:0];

vec_i = 5:5:125;                           
vec_ii = 125:-5:5;                       
vec_iii = -100:1:-51;                      
vec_iv = 3.1:0.2:43.1;                     
vec_v = [0:100, 100:-1:0, 1:49];           
vec_vi = [0:2:62, 60:-2:-4];

sums = [sum(vec_i), sum(vec_ii), sum(vec_iii), sum(vec_iv), sum(vec_v), sum(vec_vi)];
f1 = sums;
f2 = mean(sums);

vec_linspace = linspace(0, 100, 51);

vec_two = linspace(0, 10);

interval_endpoints = linspace(3, 48, 118);

%% Exercise Set 3 
% Exercise 2 

clearvars
close all
clc 

x1 = [0, pi/2, pi, 3*pi/2, 2*pi];
sin_x1 = sin(x1);

result = sin(pi:pi:5*pi);

x2 = [0, 1, 2, 3];
x3 = [1, 2, 3, 4];

x2 + 1        % [1 2 3 4]
% x2 * x3     % 1x4 * 1x4 not compatible for matrix
x2 .* x3      % [0 2 6 12]
% x2 ^ 2      % only for square matrices
x2 .^ 2       % [0 1 4 9]
2 .^ x2       % [1 2 4 8]
12 ./ x3      % [12 6 4 3]
x2 ./ x3      % [0 0.5 0.6667 0.75]
x2 - x3       % [-1 -1 -1 -1]
% x2 .+ x3    % only + operator
2 * x2        % [0 2 4 6]
2 .* x2       % [0 2 4 6]


x = linspace(-5,5,10);    
y = sin(x)./x;            
y(x==0) = 1; 

x = [-0.4, -0.2, 0, 0.2, 0.4];  

% (i)
diff_i = sin(3*x) - (3*sin(x) - 4*sin(x).^3);

% (ii) 
diff_ii = abs(sin(x/2)) - sqrt((1 - cos(x))/2);

% (iii) 
diff_iii = tan(3*x) - ( (3*tan(x) - tan(x).^3) ./ (1 - 3*tan(x).^2) );

%% Exercise Set 3 
% Exercise 3

clearvars
close all
clc 

x1 = [-3, -1, 0, 1, 3];
y1 = [7, 3, 7, 3, 7];

figure;
plot(x1, y1, '*');

figure;
plot(x1, y1, 'o');

figure;
plot(x1, y1);

figure;
plot(x1, y1, 'r');


figure;
plot(x1, y1, 'b');


figure;
plot(x1, y1, '--');

figure;
plot(x1, y1, 'ro');


x2 = -5:0.5:5;
y2 = sin(x2);
figure;
plot(x2, y2);

figure;
plot([0, 1, 2], [5, 4, 3], 'ro');

figure;
plot([-2, 5], [3, 6], 'b-');

x2 = -5:0.1:5;
y2 = sin(x2);
figure;
plot(x2, y2);


%% Exercise Set 3 
% Exercise 4

clearvars
close all
clc 

x_coarse = -3.2:0.8:3.2;
x_fine   = -3.2:0.1:3.2;
figure;
plot(x_coarse, x_coarse.^2, 'ro-'); hold on;
plot(x_fine,   x_fine.^2,   'b-');
xlabel('x'); ylabel('f(x)'); title('x^2 with two samplings');
legend('spacing 0.8','spacing 0.1');
hold off;

x = linspace(-pi, pi, 1000);
figure;
plot(x, sin(x), 'r-', x, sin(2*x), 'g--', x, sin(3*x), 'b:');
xlabel('x'); ylabel('y'); title('sin(nx)');
legend('sin(x)','sin(2x)','sin(3x)');


%% Exercise Set 3 
% Exercise 5

clearvars
close all
clc 

u = [1,2,3];
v = [-2,-3,1];

% (a)
sum_uv = u + v;         % [-1, -1, 4]
diff_uv = u - v;        % [3, 5, 2]
lincomb = 2*u - 3*v;    % [8, 13, 3]

% (b)
norm_u = norm(u);       % sqrt(14) ≈ 3.7417
norm_v = norm(v);       % sqrt(14) ≈ 3.7417

% (c) unit vectors
u_unit = u / norm_u;    % ≈ [0.2673, 0.5345, 0.8018]
v_unit = v / norm_v;    % ≈ [-0.5345, -0.8018, 0.2673]

% (d) dot product and angle
dot_uv = dot(u,v);      % -5
angle_rad = acos(dot_uv / (norm_u * norm_v));
angle_deg = angle_rad * 180 / pi;  % ≈ 110.9248

% (e) cross products
cross_uv = cross(u,v);  % [11, -7, 1]
cross_vu = cross(v,u);  % -cross_uv = [-11, 7, -1]

%% Exercise Set 3 
% Exercise 6

clearvars
close all
clc 

u = [1,2,3];
v = [-2,-3,1];
uv = cross(u,v);
vu = cross(v,u);

% origin
X0 = [0,0,0];
figure;
hold on;
quiver3(0,0,0, u(1), u(2), u(3), 0, 'r', 'LineWidth', 2);   % 0 = autoscale off variant
quiver3(0,0,0, v(1), v(2), v(3), 0, 'b', 'LineWidth', 2);
quiver3(0,0,0, uv(1), uv(2), uv(3), 0, 'g', 'LineWidth', 2);
quiver3(0,0,0, vu(1), vu(2), vu(3), 0, 'm', 'LineWidth', 2);
view(3);
axis([-12 12 -12 12 -6 12]);
xlabel('x'); 
ylabel('y'); 
zlabel('z'); 
grid on;
legend('u','v','u x v','v x u');
hold off;

hold on;
plot3([-12 12], [0 0], [0 0], 'k-'); % x-axis
plot3([0 0], [-12 12], [0 0], 'k-'); % y-axis
plot3([0 0], [0 0], [-6 12], 'k-');  % z-axis
hold off;

%% Exercise Set 3 
% Exercise 7

clearvars
close all
clc 

%f(x) = (x^2) (it is an error)
%fplot(f(x))
figure;
f = @(x) x.^2;    % correct
fplot(f, [-5,5]);

%x = [1, 2, 2, 3, 1.5, 0, 1];
%y = [0, 0, 3, 3, 4, 3, 3, 0];  % 8 elements
%plot(x,y)

x = [1, 2, 2, 3, 1.5, 0, 1];
y = [0, 0, 3, 3, 4, 3, 3];
plot(x,y,'-o'); axis equal;

x = -5:0.1:5;
y = x.^2;
%plot(y,'k')   % 1:length(y)

plot(x,y,'k'); xlabel('x'); ylabel('x^2');