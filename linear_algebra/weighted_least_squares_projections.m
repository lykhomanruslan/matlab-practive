clear; clc; close all;

load('Ex7.mat', 'V1', 'a1', 'u1', 'u2', 'w', 'M');

vTrue = V1 * a1;
t = 1:length(u1);

%% Exercise 1
c1 = (V1' * V1) \ (V1' * u1);
p1 = V1 * c1;
fprintf('\nEXERCISE 1 - coefficient vector c:\n'); disp(c1);
figure('Name', 'Exercise 1');
plot(t, u1, 'DisplayName', 'u1 (noisy)'); hold on;
plot(t, p1, 'DisplayName', 'Projection of u1');
plot(t, vTrue, 'DisplayName', 'True v = V1*a1'); hold off;
grid on; xlabel('Component index'); ylabel('Value');
title('Exercise 1 - Orthogonal projection'); legend('Location', 'best');

%% Exercise 2a
c2a = (V1' * V1) \ (V1' * u2);
p2a = V1 * c2a;
fprintf('\nEXERCISE 2a - coefficient vector c:\n'); disp(c2a);
figure('Name', 'Exercise 2a');
plot(t, u2, 'DisplayName', 'u2 (noisy)'); hold on;
plot(t, p2a, 'DisplayName', 'Standard projection');
plot(t, vTrue, 'DisplayName', 'True v = V1*a1'); hold off;
grid on; xlabel('Component index'); ylabel('Value');
title('Exercise 2a - Standard projection'); legend('Location', 'best');

%% Exercise 2b
% <x,y>_w = sum(w .* x .* y).
c2b = (V1' * (w .* V1)) \ (V1' * (w .* u2));
p2b = V1 * c2b;
fprintf('\nEXERCISE 2b - weighted coefficient vector c:\n'); disp(c2b);
figure('Name', 'Exercise 2b - Weighted projection');
plot(t, u2, 'DisplayName', 'u2 (noisy)'); hold on;
plot(t, p2b, 'DisplayName', 'Weighted projection');
plot(t, vTrue, 'DisplayName', 'True v = V1*a1'); hold off;
grid on; xlabel('Component index'); ylabel('Value');
title('Exercise 2b - Weighted projection'); legend('Location', 'best');

figure('Name', 'Exercise 2b - Weights');
plot(t, w); grid on; xlabel('Component index'); ylabel('Weight');
title('Exercise 2b - Weight vector w');

%% Exercise 3a
V = M(:, 1:3);
assert(rank(V) == 3, 'The selected columns are not independent.');
C_first5 = V \ M(:, 1:5);
fprintf('\nEXERCISE 3a - basis columns [1 2 3], rank %d\n', rank(V));
fprintf('Coefficients for m1,...,m5 (columns):\n'); disp(C_first5);

%% Exercise 3b
C_all = V \ M;
R3 = M - V * C_all;
errors3 = sum(R3.^2, 1);  % one squared Euclidean norm per column
total3 = sum(errors3);
fprintf('\nEXERCISE 3b - squared residual of each m_i:\n');
disp(errors3);
fprintf('Total squared residual: %.8f\n', total3);
exactColumns = find(errors3 < 1e-8);
fprintf('Exactly represented columns (to numerical precision): ');
fprintf('%d ', exactColumns); fprintf('\n');

%% Exercise 4
[U, D] = eig(M * M');
[eigenvalues, order] = sort(diag(D), 'descend');
Vopt = U(:, order(1:3));
Copt = Vopt' * M;     % orthonormal eigenvectors -> projection coefficients
R4 = M - Vopt * Copt;
errors4 = sum(R4.^2, 1);
total4 = sum(errors4);
fprintf('\nEXERCISE 4 - largest three eigenvalues:\n');
disp(eigenvalues(1:3));
fprintf('Squared residual for each m_i:\n'); disp(errors4);
fprintf('Minimum total squared residual: %.8f\n', total4);
fprintf('Old residual (3b): %.8f; new residual (4): %.8f\n', total3, total4);

%% Exercise 6
A_test = [2 1 1; 1 1 1; 1 0 2];
d_projection = absDetProjection(A_test);
d_builtin = abs(det(A_test));
fprintf('\nEXERCISE 6 - absolute determinant from projections: %.8f\n', d_projection);
fprintf('Verification using abs(det(A)): %.8f\n', d_builtin);

%% Local function for Exercise 6
function result = absDetProjection(A)
    [n, m] = size(A);
    assert(n == m, 'A must be square.');
    Q = zeros(n, n);  % previously constructed orthonormal directions
    result = 1;
    threshold = 1e-12 * max(1, norm(A, 'fro'));

    for i = 1:n
        ui = A(:, i);
        % Remove the projection on each previous basis direction.
        for j = 1:i-1
            ui = ui - (Q(:, j)' * ui) * Q(:, j);
        end
        length_ui = norm(ui);
        if length_ui <= threshold
            result = 0;  % linearly dependent columns
            return;
        end
        result = result * length_ui;
        Q(:, i) = ui / length_ui;
    end
end
