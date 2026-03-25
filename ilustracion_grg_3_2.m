% =========================================================================
% ILUSTRACIÓN DEL MÉTODO GRG: PASO TANGENTE Y RESTAURACIÓN
% (VERSIÓN MODO SEGURO PARA VIRTUALBOX)
% =========================================================================
clear; clc; close all;

% Forzamos renderizado por software para evitar crashes de Java
opengl software; 

% 1. Configuración de la Figura
figure('Name', 'GRG: Fase de Restauración', 'Color', 'w');
hold on; grid on; axis equal; axis([-0.5 2.5 -0.5 4.5]);
xlabel('x_1 (Variable No Básica - Independiente)', 'FontWeight', 'bold'); 
ylabel('x_2 (Variable Básica - Dependiente)', 'FontWeight', 'bold');
title('GRG: Paso Tangente y Fase de Restauración', 'FontSize', 12);

% 2. Curvas de nivel de la función objetivo: f(x) = x1^2 + (x2 - 2)^2
% Son círculos concéntricos en (0,2). Las dibujamos con trigonometría básica
ang = linspace(0, 2*pi, 100);
for r = [1, 1.5, 2.236] % Radios arbitrarios para ilustrar
    plot(r*cos(ang), 2 + r*sin(ang), 'g--', 'LineWidth', 1, 'HandleVisibility', 'off');
end

% 3. Variedad Factible (Restricción no lineal): c(x) = x2 - x1^2 = 0
x1_val = linspace(-0.5, 2.5, 100);
x2_val = x1_val.^2;
plot(x1_val, x2_val, 'r', 'LineWidth', 2, 'DisplayName', 'Variedad Factible c(x)=0');

% 4. Punto actual en la restricción
xk = [1; 1];
plot(xk(1), xk(2), 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'DisplayName', 'Iterado actual x_k');

% 5. Cálculo Matemático de Jacobianas y Gradientes
% J(x) = [dc/dx1, dc/dx2] = [-2*x1, 1]
JN = -2 * xk(1); % Submatriz de variable no básica (-2)
JB = 1;          % Submatriz de variable básica (1)

% grad_f = [2*x1; 2*(x2 - 2)]
grad_N = 2 * xk(1);         % (2)
grad_B = 2 * (xk(2) - 2);   % (-2)

% 6. Gradiente Reducido (gR)
% gR = grad_N - (inv(JB)*JN)' * grad_B
gR = grad_N - (JB \ JN)' * grad_B; % 2 - (-2)*(-2) = -2

% 7. Paso Tangente (Fase de Optimización)
alpha = 0.4; % Tamaño de paso arbitrario
dxN = -alpha * gR;        % Nos movemos en dirección opuesta al gradiente reducido (+0.8)
dxB = -(JB \ JN) * dxN;   % Respuesta lineal de la variable básica (+1.6)

x_hat = xk + [dxN; dxB];  % Nuevo punto propuesto (1.8, 2.6)

% Dibujamos el paso tangente
plot([xk(1), x_hat(1)], [xk(2), x_hat(2)], 'b-', 'LineWidth', 2, 'DisplayName', 'Paso Tangente (Linealización)');
plot(x_hat(1), x_hat(2), 's', 'MarkerSize', 8, 'MarkerFaceColor', 'c', 'MarkerEdgeColor', 'b', 'DisplayName', 'Punto Infactible \hat{x}');

% 8. Fase de Restauración (Newton-Raphson)
% Manteniendo xN fijo (movimiento estrictamente vertical en la gráfica)
x_new = x_hat;
c_val = x_new(2) - x_new(1)^2; % Evaluación de la violación: 2.6 - 1.8^2 = -0.64

% Un solo paso de Newton es suficiente porque c(x) es lineal respecto a x2 (JB=1)
x_new(2) = x_new(2) - (1/JB) * c_val; % Corrige de 2.6 a 3.24

% Dibujamos la restauración ortogonal
plot([x_hat(1), x_new(1)], [x_hat(2), x_new(2)], 'm--', 'LineWidth', 2, 'DisplayName', 'Restauración (Newton)');
plot(x_new(1), x_new(2), 'd', 'MarkerSize', 8, 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'DisplayName', 'Nuevo Iterado x_{k+1}');

legend('Location', 'northwest');
drawnow;

% 9. Salida a Consola
disp('--- ALGORITMO GRG ---');
fprintf('Gradiente Reducido gR: %.2f\n', gR);
fprintf('Paso para Variable No Básica (x1): %.2f\n', dxN);
fprintf('Paso Predictivo Variable Básica (x2): %.2f\n', dxB);
fprintf('Punto Tangente Infactible: [%.2f, %.2f]\n', x_hat(1), x_hat(2));
fprintf('Violación de restricción c(x): %.2f\n', c_val);
disp('Aplicando Newton-Raphson manteniendo x1 constante...');
fprintf('Nuevo punto restaurado factible: [%.2f, %.2f]\n', x_new(1), x_new(2));
fprintf('Verificación c(x_new): %.2f\n', x_new(2) - x_new(1)^2);
