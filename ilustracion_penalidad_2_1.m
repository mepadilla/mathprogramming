% =========================================================================
% ILUSTRACIÓN DEL MÉTODO DE PENALIDAD CUADRÁTICA EXTERNA (VERSIÓN ÓPTIMA)
% =========================================================================
clear; clc; close all;

% 1. Definición del Dominio
[x1, x2] = meshgrid(-1:0.05:3, -1:0.05:3);

% 2. Función Objetivo y Restricción
f = x1.^2 + x2.^2;
c1 = x1 + x2 - 2;

% 3. Parámetros de Penalidad a evaluar
mu_vals = [1, 10, 100];
n_mu = length(mu_vals); % Cantidad de iteraciones
colores = {'g', 'b', 'm'};

% 4. Configuración de la Figura
figure('Name', 'Evolución de la Penalidad', 'Color', 'w', 'Position', [100, 100, 950, 350]);

disp('--- ANÁLISIS DE CONVERGENCIA Y CONDICIONAMIENTO ---');
disp(' ');

% --- CORRECCIÓN: Preasignación de memoria para evitar warnings ---
trayectoria_x1 = zeros(1, n_mu);
trayectoria_x2 = zeros(1, n_mu);

for i = 1:n_mu
    mu = mu_vals(i);
    
    % Función de Penalidad P(x; mu)
    P = f + (mu/2) * (c1.^2);
    
    % Minimizador analítico
    x_k = [mu / (1 + mu), mu / (1 + mu)];
    
    % --- CORRECCIÓN: Asignación por índice ---
    trayectoria_x1(i) = x_k(1);
    trayectoria_x2(i) = x_k(2);
    
    % Hessiana y número de condición
    H_P = [2 + mu, mu; 
           mu,     2 + mu];
    autovalores = eig(H_P);
    kappa = max(autovalores) / min(autovalores);
    
    % Salida de consola
    fprintf('Iteración k=%d | Parámetro mu = %d\n', i, mu);
    fprintf('  Minimizador x_k = [%.4f, %.4f]\n', x_k(1), x_k(2));
    fprintf('  Violación c1 = %.4f\n', x_k(1) + x_k(2) - 2);
    fprintf('  Número Condición kappa = %.1f\n\n', kappa);
    
    % --- Generación de Gráficos ---
    subplot(1, 3, i);
    hold on; grid on; axis equal; axis([-0.5 2.5 -0.5 2.5]);
    
    % Controlamos los niveles del contorno para evitar warnings por alta pendiente
    niveles = linspace(min(P(:)), min(P(:)) + 25, 20);
    contour(x1, x2, P, niveles, 'LineWidth', 1);
    
    % Dibujar restricción manualmente (y = 2 - x)
    x_line = [-0.5, 2.5];
    y_line = 2 - x_line;
    plot(x_line, y_line, 'r', 'LineWidth', 2, 'DisplayName', 'Restricción');
    
    % Óptimo verdadero
    plot(1, 1, 'p', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k');
    
    % Minimizador actual
    plot(x_k(1), x_k(2), 'o', 'MarkerSize', 8, 'MarkerFaceColor', colores{i}, 'MarkerEdgeColor', 'k');
    
    % Dibujar la trayectoria acumulada hasta este paso
    if i > 1
        % Graficamos solo los puntos calculados hasta la iteración actual 'i'
        plot(trayectoria_x1(1:i), trayectoria_x2(1:i), 'k--', 'LineWidth', 1.5);
    end
    
    title(['\mu = ', num2str(mu)], 'FontSize', 12);
    xlabel('x_1'); ylabel('x_2');
end
