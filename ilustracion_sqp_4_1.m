% =========================================================================
% ILUSTRACIÓN DEL MÉTODO SQP: LINEALIZACIÓN Y SUBPROBLEMA QP
% (VERSIÓN MODO SEGURO PARA VIRTUALBOX)
% =========================================================================
clear; clc; close all;

% Forzamos renderizado por software
opengl software; 

% 1. Configuración de la Figura
figure('Name', 'Subproblema SQP', 'Color', 'w', 'Position', [150, 150, 750, 550]);
hold on; grid on; axis equal; axis([-1 6 -1 5]);
xlabel('x_1', 'FontWeight', 'bold'); ylabel('x_2', 'FontWeight', 'bold');
title('SQP: Linealización de Restricciones y Paso QP', 'FontSize', 12);

% 2. El Problema Original
% min f(x) = (x1 - 3)^2 + (x2 - 3)^2
% s.a c(x) = x1^2 + x2^2 - 4 <= 0  (Círculo de radio 2)

% Dibujamos la restricción real no lineal (Círculo rojo)
ang = linspace(0, 2*pi, 100);
plot(2*cos(ang), 2*sin(ang), 'r', 'LineWidth', 2, 'DisplayName', 'Restricción Real no lineal c(x) \leq 0');

% Dibujamos curvas de nivel de la función objetivo (Círculos centrados en 3,3)
for r = [1, 2, 3]
    plot(3 + r*cos(ang), 3 + r*sin(ang), 'g--', 'LineWidth', 1, 'HandleVisibility', 'off');
end

% 3. El Iterado Actual (Infactible)
xk = [1; 3];
plot(xk(1), xk(2), 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'DisplayName', 'Iterado actual x_k (Infactible)');

% 4. Matemáticas del Subproblema SQP en x_k
% Evaluaciones:
% c(xk) = 1^2 + 3^2 - 4 = 10 - 4 = 6 (Violación positiva)
c_val = 6;
% grad_c(xk) = [2*x1; 2*x2] = [2; 6]
a = [2; 6]; 
% grad_f(xk) = [2*(x1-3); 2*(x2-3)] = [-4; 0]
g = [-4; 0];
% Hessiana aproximada H_k (Asumiremos la identidad I para simplificar el QP)
H = eye(2);

% 5. Linealización de la restricción: c(xk) + grad_c^T * d <= 0
% a^T * (x - xk) + c <= 0  => 2(x1 - 1) + 6(x2 - 3) + 6 = 0
% 2*x1 + 6*x2 - 14 = 0 => x1 + 3*x2 = 7
% Dibujamos el hiperplano linealizado
x1_lin = -1:6;
x2_lin = (7 - x1_lin) / 3;
plot(x1_lin, x2_lin, 'm-', 'LineWidth', 2, 'DisplayName', 'Restricción Linealizada en x_k');

% 6. Resolución Analítica del Subproblema QP
% min 0.5*d^T*d + g^T*d  s.t. a^T*d + c <= 0
% Si fuera irrestricto, d = -g = [4; 0].
% Revisamos si la solución irrestricta cumple la restricción linealizada:
% a^T*(-g) + c = [2, 6]*[4; 0] + 6 = 8 + 6 = 14 > 0 (No la cumple)
% Por tanto, la restricción está activa. Resolvemos con multiplicador de Lagrange:
% lambda = (c - a^T*g) / (a^T*a)
lambda = (c_val - dot(a, g)) / dot(a, a); % (6 - (-8)) / 40 = 14/40 = 0.35

% Calculamos la dirección d_k
dk = -g - lambda * a; % [4; 0] - 0.35*[2; 6] = [3.3; -2.1]
x_new = xk + dk;      % [4.3; 0.9]

% 7. Dibujar el Paso SQP
quiver(xk(1), xk(2), dk(1), dk(2), 0, 'b', 'LineWidth', 2, 'MaxHeadSize', 0.2, 'DisplayName', 'Dirección QP (d_k)');
plot(x_new(1), x_new(2), 's', 'MarkerSize', 8, 'MarkerFaceColor', 'c', 'MarkerEdgeColor', 'b', 'DisplayName', 'Nuevo Iterado x_{k+1}');

legend('Location', 'northeast');
drawnow;

% 8. Salida a Consola
disp('--- SUBPROBLEMA DE PROGRAMACIÓN CUADRÁTICA (SQP) ---');
fprintf('Iterado actual x_k: [%.1f, %.1f]\n', xk(1), xk(2));
fprintf('Violación de la restricción real: c(x_k) = %.1f > 0 (Infactible)\n', c_val);
disp('Generando aproximación lineal de la restricción...');
fprintf('Gradiente de f(x_k): [%.1f, %.1f]^T\n', g(1), g(2));
fprintf('Gradiente de c(x_k): [%.1f, %.1f]^T\n', a(1), a(2));
disp('Resolviendo el Subproblema QP...');
fprintf('Multiplicador de Lagrange del QP: lambda = %.2f\n', lambda);
fprintf('Dirección de paso d_k: [%.1f, %.1f]^T\n', dk(1), dk(2));
fprintf('Nuevo iterado x_{k+1}: [%.1f, %.1f]\n', x_new(1), x_new(2));
fprintf('Verificación en restricción linealizada: a^T*d_k + c = %.1f (Debe ser 0)\n', dot(a, dk) + c_val);
