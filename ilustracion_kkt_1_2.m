% =========================================================================
% ILUSTRACIÓN DE LAS CONDICIONES KKT (ÓPTIMO RESTRINGIDO)
% =========================================================================
clear; clc; close all;

% 1. Definición del problema
% min f(x) = (x1 - 2)^2 + (x2 - 2)^2
% s.a. c1(x) = x1 + x2 - 2 <= 0  (Restricción Activa en el óptimo)
%      c2(x) = -x1 <= 0          (Restricción Inactiva en el óptimo)

[x1, x2] = meshgrid(-1:0.05:3, -1:0.05:3);
f = (x1 - 2).^2 + (x2 - 2).^2;

% 2. Gráficos base
figure('Name', 'Condiciones KKT', 'Color', 'w', 'Position', [150, 150, 700, 600]);
hold on; grid on; axis equal; axis([-0.5 3 -0.5 3]);
xlabel('x_1', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('x_2', 'FontSize', 12, 'FontWeight', 'bold');
title('Equilibrio de Gradientes KKT en el Óptimo', 'FontSize', 14);

% Curvas de nivel y región factible
contour(x1, x2, f, 20, 'LineWidth', 1);
fill([-0.5, 2.5, -0.5], [2.5, -0.5, -0.5], 'g', 'FaceAlpha', 0.1, 'EdgeColor', 'none');
fimplicit(@(x,y) x + y - 2, [-1 3 -1 3], 'r', 'LineWidth', 2, 'DisplayName', 'c_1(x) \leq 0');
xline(0, 'b', 'LineWidth', 2, 'DisplayName', 'c_2(x) \leq 0');

% 3. El punto óptimo conocido analíticamente
x_opt = [1, 1]';
plot(x_opt(1), x_opt(2), 'p', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'DisplayName', 'Óptimo x^*');

% 4. Verificación Numérica de KKT
fprintf('--- VERIFICACIÓN DE CONDICIONES KKT EN x* = [%.2f, %.2f]^T ---\n\n', x_opt(1), x_opt(2));

% A. Gradientes en x_opt
grad_f = [2*(x_opt(1)-2); 2*(x_opt(2)-2)]; % [-2; -2]
grad_c1 = [1; 1];
grad_c2 = [-1; 0];

% B. Multiplicadores de Lagrange (Calculados analíticamente)
% -grad_f = lambda1*grad_c1 + lambda2*grad_c2
lambda = [2; 0]; 

fprintf('1. Factibilidad Primal:\n');
c1_val = x_opt(1) + x_opt(2) - 2;
c2_val = -x_opt(1);
fprintf('   c1(x*) = %.2f <= 0\n', c1_val);
fprintf('   c2(x*) = %.2f <= 0\n\n', c2_val);

fprintf('2. Factibilidad Dual:\n');
fprintf('   lambda_1 = %.2f >= 0\n', lambda(1));
fprintf('   lambda_2 = %.2f >= 0\n\n', lambda(2));

fprintf('3. Complementariedad Laxa:\n');
fprintf('   lambda_1 * c1(x*) = %.2f * %.2f = %.2f\n', lambda(1), c1_val, lambda(1)*c1_val);
fprintf('   lambda_2 * c2(x*) = %.2f * %.2f = %.2f\n\n', lambda(2), c2_val, lambda(2)*c2_val);

fprintf('4. Estacionariedad (Equilibrio):\n');
estacionariedad = grad_f + lambda(1)*grad_c1 + lambda(2)*grad_c2;
fprintf('   grad_f + lambda_1*grad_c1 + lambda_2*grad_c2 = [%.2f; %.2f]\n', estacionariedad(1), estacionariedad(2));

% 5. Graficar vectores de gradiente (Escalados para visualización)
q1 = quiver(x_opt(1), x_opt(2), -grad_f(1), -grad_f(2), 0, 'k', 'LineWidth', 2, 'MaxHeadSize', 0.5);
q2 = quiver(x_opt(1), x_opt(2), lambda(1)*grad_c1(1), lambda(1)*grad_c1(2), 0, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5);

legend([q1, q2], {'Dirección de Máximo Descenso (-\nabla f)', '\lambda_1 \nabla c_1 (Fuerza restrictiva)'}, 'Location', 'northeast');
