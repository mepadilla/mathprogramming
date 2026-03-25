% =========================================================================
% ILUSTRACIÓN DEL MÉTODO DE ZOUTENDIJK: GEOMETRÍA DE CONOS
% (VERSIÓN MODO SEGURO PARA VIRTUALBOX - SIN TRANSPARENCIAS)
% =========================================================================
clear; clc; close all;

% Forzamos el renderizado por software desde el propio script por seguridad
opengl software; 

% 1. Configuración de la Figura
figure('Name', 'Conos de Zoutendijk', 'Color', 'w');
hold on; grid on; axis equal; axis([0 4 0 4]);
title('Intersección de Conos: Búsqueda de la Dirección d_k', 'FontSize', 12);
xlabel('x_1'); ylabel('x_2');

% 2. Punto actual en la frontera
xk = [1.5; 1.5];

% 3. Trazado manual de la Restricción (x1 + x2 = 3) para evitar 'fill'
plot([0 4], [3 -1], 'r', 'LineWidth', 2, 'DisplayName', 'Frontera: c_1(x) = 0');

% 4. Trazado manual de la curva de nivel que pasa por x_k para evitar 'contour'
% f(x) = (x1-3)^2 + (x2-2)^2. En x_k=(1.5, 1.5), f = 2.5
% Es un círculo de radio sqrt(2.5) centrado en (3,2)
ang = linspace(0, 2*pi, 100);
r = sqrt(2.5);
plot(3 + r*cos(ang), 2 + r*sin(ang), 'g--', 'LineWidth', 2, 'DisplayName', 'Curva de nivel f(x)=2.5');

% Dibujamos el punto x_k
plot(xk(1), xk(2), 'ko', 'MarkerSize', 8, 'MarkerFaceColor', 'y', 'DisplayName', 'Iterado x_k');

% 5. Vectores de Gradiente y Descenso
grad_c = [1; 1];
max_desc = [3; 1]; % -grad_f
dk = [1; -1];      % Solución del LP de Zoutendijk

% 6. Dibujo de Vectores usando 'quiver' básico
quiver(xk(1), xk(2), grad_c(1)*0.8, grad_c(2)*0.8, 0, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5, 'DisplayName', '\nabla c_1 (Normal)');
quiver(xk(1), xk(2), max_desc(1)*0.25, max_desc(2)*0.25, 0, 'k', 'LineWidth', 2, 'MaxHeadSize', 0.5, 'DisplayName', '-\nabla f (Máx. Descenso)');
quiver(xk(1), xk(2), dk(1)*1.2, dk(2)*1.2, 0, 'b', 'LineWidth', 3, 'MaxHeadSize', 0.3, 'DisplayName', 'Dirección Factible d_k');

% 7. Trazado manual del Cono (solo las líneas límite, sin relleno)
plot([xk(1), xk(1)+1.5], [xk(2), xk(2)-1.5], 'b:', 'LineWidth', 2, 'HandleVisibility', 'off');
plot([xk(1), xk(1)+0.5], [xk(2), xk(2)-1.5], 'b:', 'LineWidth', 2, 'DisplayName', 'Límites del Cono');

legend('Location', 'northeast');

% 8. Salida de Consola
disp('--- SUBPROBLEMA DE ZOUTENDIJK ---');
disp('Gradiente de f en x_k: [-3.0, -1.0]^T');
disp('Gradiente de c1 en x_k: [1.0, 1.0]^T');
disp('Dirección óptima d_k (solución LP): [1.0, -1.0]^T');
disp('Verificación de Descenso: Cumple (Ángulo obtuso con grad_f)');
disp('Verificación de Factibilidad: Cumple (Tangente a la frontera)');
