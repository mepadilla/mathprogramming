% =========================================================================
% ILUSTRACIÓN DEL PROBLEMA DE PNL, REGIÓN FACTIBLE Y CONJUNTO ACTIVO
% Maestría en Matemáticas Computacionales
% =========================================================================
clear; clc; close all;

% 1. Definición del dominio para la visualización
[x1, x2] = meshgrid(-1:0.05:4, -1:0.05:4);

% 2. Definición de la Función Objetivo y Restricciones
f = (x1 - 3).^2 + (x2 - 3).^2;
c1 = x1.^2 + x2.^2 - 4;  % Restricción no lineal
c2 = -x1;                % Restricción lineal

% 3. Creación de la figura
figure('Name', 'Topología del PNL', 'Color', 'w', 'Position', [100, 100, 700, 600]);
hold on; grid on; axis equal;
axis([-1 4 -1 4]);
xlabel('x_1', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('x_2', 'FontSize', 12, 'FontWeight', 'bold');
title('Topología de PNL, Conjunto Factible y Gradientes', 'FontSize', 14);

% 4. Dibujar curvas de nivel de la función objetivo
[M, c] = contour(x1, x2, f, 20, 'LineWidth', 1.2);
colormap('parula');
colorbar;

% 5. Sombrear la Región Factible (Omega)
% Para visualización, graficamos los límites de c1=0 y c2=0
fimplicit(@(x,y) x.^2 + y.^2 - 4, [-1 4 -1 4], 'r', 'LineWidth', 2.5, 'DisplayName', 'c_1(x) = 0');
xline(0, 'b', 'LineWidth', 2.5, 'DisplayName', 'c_2(x) = 0');

% 6. Análisis del Conjunto Activo en dos puntos de prueba
tol = 1e-6; % Tolerancia numérica para igualdad estricta

% Puntos a evaluar
x_factible_estricto = [1, 1];
x_optimo_local = [sqrt(2), sqrt(2)]; % Minimizador sujeto a las restricciones

puntos = [x_factible_estricto; x_optimo_local];
etiquetas = {'Punto Factible Estricto', 'Óptimo Local (Frontera)'};
colores = {'m', 'k'};

fprintf('--- ANÁLISIS DEL CONJUNTO ACTIVO ---\n\n');

for i = 1:size(puntos, 1)
    p = puntos(i, :);
    plot(p(1), p(2), 'o', 'MarkerSize', 8, 'MarkerFaceColor', colores{i}, ...
         'MarkerEdgeColor', 'k', 'DisplayName', etiquetas{i});
    
    % Evaluar restricciones en el punto
    val_c1 = p(1)^2 + p(2)^2 - 4;
    val_c2 = -p(1);
    
    fprintf('Evaluando %s en x = [%.3f, %.3f]:\n', etiquetas{i}, p(1), p(2));
    fprintf('  c1(x) = %.4f\n', val_c1);
    fprintf('  c2(x) = %.4f\n', val_c2);
    
    % Determinar Conjunto Activo A(x)
    A_x = [];
    if abs(val_c1) < tol; A_x = [A_x, 1]; end
    if abs(val_c2) < tol; A_x = [A_x, 2]; end
    
    if isempty(A_x)
        fprintf('  -> Conjunto Activo A(x) = Vacío (Punto estrictamente interior)\n');
    else
        fprintf('  -> Conjunto Activo A(x) = { %s }\n', num2str(A_x));
        
        % Si hay restricciones activas, graficar los gradientes (Suavidad C^2)
        % Gradiente objetivo: df = [2*(x1-3), 2*(x2-3)]
        grad_f = [2*(p(1)-3), 2*(p(2)-3)];
        % Gradiente c1: dc1 = [2*x1, 2*x2]
        grad_c1 = [2*p(1), 2*p(2)];
        
        % Normalizamos para mejor visualización
        grad_f = grad_f / norm(grad_f);
        grad_c1 = grad_c1 / norm(grad_c1);
        
        quiver(p(1), p(2), grad_f(1), grad_f(2), 0.5, 'k', 'LineWidth', 2, 'MaxHeadSize', 0.5, 'DisplayName', '\nabla f(x*)');
        quiver(p(1), p(2), grad_c1(1), grad_c1(2), 0.5, 'r', 'LineWidth', 2, 'MaxHeadSize', 0.5, 'DisplayName', '\nabla c_1(x*)');
    end
    fprintf('\n');
end

legend('Location', 'northeastoutside');
