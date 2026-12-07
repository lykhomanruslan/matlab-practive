clear;
clc;
close all;

%% Problem 6
% (a)

% Surface:
% z = g(x,y) = (x^2 + y^2)/2

% Parametrization:
% r(x,y) = (x, y, (x^2 + y^2)/2)

% Partial derivatives:
% rx = (1, 0, x)
% ry = (0, 1, y)

% Cross product:
% rx x ry = (-x, -y, 1)

% Norm of the cross product:
% ||rx x ry|| = sqrt(1 + x^2 + y^2)

% Upward unit normal:
% n(x,y) = (-x, -y, 1)/sqrt(1 + x^2 + y^2)

% Surface area integral:
% A = integral over D of sqrt(1 + x^2 + y^2) dx dy
% where D = [-1,1] x [-1,1].


%% (b)

% Surface grid
[X,Y] = meshgrid(linspace(-1,1,41));
Z = (X.^2 + Y.^2)/2;

figure('Color','w','WindowStyle','normal');
surf(X,Y,Z);
hold on;

% Coarser grid for normal vectors
[Xn,Yn] = meshgrid(linspace(-1,1,7));
Zn = (Xn.^2 + Yn.^2)/2;

% Calculate unit normal vectors
L = sqrt(1 + Xn.^2 + Yn.^2);

Nx = -Xn./L;
Ny = -Yn./L;
Nz = 1./L;

% Fixed arrow length of 0.35 coordinate units
quiver3(Xn,Yn,Zn,0.35*Nx,0.35*Ny,0.35*Nz,0,'k');

axis equal;
grid on;
xlabel('x');
ylabel('y');
zlabel('z');
title('Surface with upward unit normals');
view(3);
hold off;
drawnow;
shg;


%% (c)

f = @(x,y) sqrt(1 + x.^2 + y.^2);

A = integral2(f,-1,1,-1,1);

% Area of the projection
D = 2*2;

fprintf('Surface area: %.6f\n',A);
fprintf('Projected area: %.6f\n',D);
fprintf('Difference: %.6f\n',A-D);

% Explanation:
% The norm of the cross product measures how much
% a small area in the xy-plane is stretched when
% mapped onto the surface.
%
% Since sqrt(1 + x^2 + y^2) >= 1, the curved
% surface has a larger area than its projection.

R = 2;

%% Problem 7
% (a)

% Parametrization of the sphere:
% r(phi,theta) = (R*sin(phi)*cos(theta),
%                 R*sin(phi)*sin(theta),
%                 R*cos(phi))

% Partial derivative with respect to phi:
% r_phi = (R*cos(phi)*cos(theta),
%          R*cos(phi)*sin(theta),
%         -R*sin(phi))

% Partial derivative with respect to theta:
% r_theta = (-R*sin(phi)*sin(theta),
%             R*sin(phi)*cos(theta),
%             0)

% Cross product:
% r_phi x r_theta =
% R^2*sin(phi)*(sin(phi)*cos(theta),
%               sin(phi)*sin(theta),
%               cos(phi))

% The cross product can also be written as:
% r_phi x r_theta = R*sin(phi)*r

% Since R*sin(phi) > 0 for 0 < phi < pi,
% the cross product points outward.

% Norm of the cross product:
% ||r_phi x r_theta|| = R^2*sin(phi)

% Outward unit normal:
% n = (sin(phi)*cos(theta),
%      sin(phi)*sin(theta),
%      cos(phi))

% Since F(x,y,z) = (x,y,z):
% F(r) = r

% The integrand is:
% h(phi,theta) = F(r) dot (r_phi x r_theta)
%              = R*sin(phi)*(r dot r)
%              = R^3*sin(phi)

% For R = 2:
% h(phi,theta) = 8*sin(phi)

% The poles and the repeated meridian do not
% affect the integral because they have zero
% surface area.


%% (b)

[Phi,Theta] = meshgrid(linspace(0,pi,41), ...
                      linspace(0,2*pi,41));

X = R*sin(Phi).*cos(Theta);
Y = R*sin(Phi).*sin(Theta);
Z = R*cos(Phi);

figure('Color','w','WindowStyle','normal');
surf(X,Y,Z);
hold on;

% Midpoint grid avoids repeating arrows at
% the poles and the repeated meridian.
phi = ((1:6)-0.5)*pi/6;
theta = ((1:12)-0.5)*2*pi/12;

[PhiN,ThetaN] = meshgrid(phi,theta);

% Outward unit normal vectors
Nx = sin(PhiN).*cos(ThetaN);
Ny = sin(PhiN).*sin(ThetaN);
Nz = cos(PhiN);

% Starting points of the normal vectors
Xn = R*Nx;
Yn = R*Ny;
Zn = R*Nz;

% Fixed arrow length of 0.35 coordinate units
quiver3(Xn,Yn,Zn,0.35*Nx,0.35*Ny,0.35*Nz,0,'k');

axis equal;
grid on;
xlabel('x');
ylabel('y');
zlabel('z');
title('Sphere with outward unit normals');
view(3);
hold off;
drawnow;
shg;

%% (c)

% Gauss's divergence theorem:
% Flux = triple integral of div(F) over V.

% F = (x,y,z)
% div(F) = 1 + 1 + 1 = 3

% Volume of the sphere:
% V = (4/3)*pi*R^3

% Exact flux:
% Flux = 3*(4/3)*pi*R^3
%      = 4*pi*R^3
%      = 32*pi

exactFlux = 4*pi*R^3;

fprintf('Exact flux: %.6f\n\n',exactFlux);
fprintf('N\tFlux\t\tAbsolute error\n');

N_values = [10 20 40 80];

for N = N_values

    dphi = pi/N;
    dtheta = 2*pi/N;

    % Midpoint grid
    phi = ((1:N)-0.5)*dphi;
    theta = ((1:N)-0.5)*dtheta;

    [Phi,Theta] = meshgrid(phi,theta);

    % Integrand
    H = R^3*sin(Phi);

    % Midpoint approximation
    flux = dphi*dtheta*sum(H(:));

    % Absolute error
    absError = abs(flux-exactFlux);

    fprintf('%d\t%.6f\t%.6f\n',N,flux,absError);

end

%% (d) Explanation

% When N doubles, the absolute error decreases
% approximately four times.
%
% Therefore, the midpoint method has second-order
% convergence: E = O(N^(-2)).

% The surface area factor is:
% ||r_phi x r_theta|| = R^2*sin(phi)

% This factor is included in the integrand:
% h = (F dot n)*R^2*sin(phi)
%   = R*R^2*sin(phi)
%   = R^3*sin(phi)

% The unit normal only describes the direction.
% It does not include the surface area factor.
% Therefore, replacing the cross product with
% only the unit normal would give incorrect flux.


%% Q&A
% How can we determine whether a parametrization produces inward or outward normal vectors for a more complicated closed surface?