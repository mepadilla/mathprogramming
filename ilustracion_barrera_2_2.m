% =========================================================================
% ILUSTRACIÓN DEL MÉTODO DE BARRERA LOGARÍTMICA (PUNTO INTERIOR)
% =========================================================================
clear; clc; close all;

% 1. Definición del Dominio (Solo el primer cuadrante)
[x1, x2] = meshgrid(0:0.05:4, 0:0.05:4);

% 2. Función Objetivo: min x1^2 + x2^2 (Minimizador irrestricto en 0,0)
f = x1.^2 + x2.^2;

% 3. Restricción de Desigualdad: x1 + x2 >= 2  => c1(x) = -x1 - x2 + 2 <= 0
% Para la barrera, el argumento del logaritmo debe ser positivo (-c1 > 0)
c1 = -x1 - x2 + 2;

% Filtramos los valores infactibles para que el logaritmo no genere números complejos
c1_seguro = c1;
c1_seguro(c1_seguro >= 0) = NaN; 

% 4. Sucesión del parámetro de barrera (Decreciente)
theta_vals = [10, 2, 0.1];
n_theta = length(theta_vals);
colores = {'g', 'b', 'm'};

figure('Name', 'Evolución de la Barrera Logarítmica', 'Color', 'w');
disp('--- ANÁLISIS DE LA TRAYECTORIA CENTRAL (PUNTO INTERIOR) ---');
disp(' ');

% Preasignación de memoria
trayectoria_x1 = zeros(1, n_theta);
trayectoria_x2 = zeros(1, n_theta);

for i = 1:n_theta
    theta = theta_vals(i);
    
    % Función de Barrera B(x; theta)
    B = f - theta * log(-c1_seguro);
    
    % Minimizador analítico (resolviendo grad B = 0)
    % x_opt = (1 + sqrt(1 + theta)) / 2;
    x_opt = (1 + sqrt(1 + theta)) / 2;
    x_k = [x_opt, x_opt];
    
    trayectoria_x1(i) = x_k(1);
    trayectoria_x2(i) = x_k(2);
    
    % Salida de consola
    fprintf('Iteración k=%d | Parámetro theta = %.1f\n', i, theta);
    fprintf('  Minimizador x_k = [%.4f, %.4f]\n', x_k(1), x_k(2));
    fprintf('  Estado de c1(x_k) = %.4f (Estrictamente Factible)\n\n', -x_k(1) - x_k(2) + 2);
    
    % --- Gráficos ---
    subplot(1, 3, i);
    hold on; grid on; axis equal; axis([0 4 0 4]);
    
    % Curvas de nivel de B(x; theta)
    niveles = linspace(min(min(B)), min(min(B)) + 20, 20);
    contour(x1, x2, B, niveles, 'LineWidth', 1);
    
    % Frontera de la región factible y sombreado infactible
    plot([0, 2], [2, 0], 'r', 'LineWidth', 2, 'DisplayName', 'Frontera');
    fill([0, 2, 0], [0, 0, 2], 'r', 'FaceAlpha', 0.1, 'EdgeColor', 'none');
    
    % Óptimo verdadero en la frontera (1,1)
    plot(1, 1, 'p', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k');
    
    % Minimizador actual de la barrera
    plot(x_k(1), x_k(2), 'o', 'MarkerSize', 8, 'MarkerFaceColor', colores{i}, 'MarkerEdgeColor', 'k');
    
    % Trayectoria Central
    if i > 1
        plot(trayectoria_x1(1:i), trayectoria_x2(1:i), 'k-', 'LineWidth', 1.5);
    end
    
    title(['\theta = ', num2str(theta)], 'FontSize', 12);
    xlabel('x_1'); ylabel('x_2');
    drawnow; % Evita crashes de Java en VirtualBox
end
