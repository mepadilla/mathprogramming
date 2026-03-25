% =========================================================================
% ILUSTRACIÓN DE FMINCON: COMPARATIVA DE ALGORITMOS (IP, SQP, ACTIVE-SET)
% (VERSIÓN MODO SEGURO PARA VIRTUALBOX)
% =========================================================================
clear; clc; close all;
global historial_x; % Variable global para guardar la trayectoria

% Forzamos renderizado por software
opengl software; 

% 1. Definición del Problema PNL
% Objetivo: min (x1 - 3)^2 + (x2 - 3)^2  (Mínimo irrestricto en [3, 3])
fun = @(x) (x(1) - 3)^2 + (x(2) - 3)^2;

% Restricción No Lineal: x1^2 + x2^2 <= 4 (Círculo de radio 2 centrado en origen)
nonlcon = @(x) deal([], x(1)^2 + x(2)^2 - 4);

% Punto inicial compartido (Infactible, fuera del círculo)
x0 = [-1; 4];

% 2. Configuración de los Algoritmos a evaluar
algoritmos = {'interior-point', 'sqp', 'active-set'};
nombres = {'Punto Interior (Primal-Dual)', 'SQP (Cuadrática Secuencial)', 'Conjunto Activo (Active-Set)'};

% Configuración de la Figura
figure('Name', 'Comparativa fmincon', 'Color', 'w', 'Position', [100, 100, 1000, 350]);
disp('--- EVALUACIÓN MULTIPARADIGMA DE FMINCON ---');

for i = 1:length(algoritmos)
    % Limpiamos el historial para la nueva corrida
    historial_x = [];
    
    % Opciones del solver: asignamos el algoritmo y una función para capturar el paso a paso
    opciones = optimoptions('fmincon', ...
        'Algorithm', algoritmos{i}, ...
        'Display', 'off', ...
        'OutputFcn', @rutina_captura);
    
    % Ejecución de fmincon
    tic;
    [x_opt, fval, exitflag, output] = fmincon(fun, x0, [], [], [], [], [], [], nonlcon, opciones);
    tiempo = toc;
    
    % Salida a Consola
    fprintf('\nAlgoritmo: %s\n', algoritmos{i});
    fprintf('  Iteraciones: %d | Evaluaciones de función: %d\n', output.iterations, output.funcCount);
    fprintf('  Óptimo encontrado: [%.4f, %.4f]\n', x_opt(1), x_opt(2));
    
    % --- Gráficos Seguros ---
    subplot(1, 3, i);
    hold on; grid on; axis equal; axis([-2 4 -2 5]);
    
    % Dibujar restricción (Círculo c(x) <= 0)
    ang = linspace(0, 2*pi, 100);
    plot(2*cos(ang), 2*sin(ang), 'r', 'LineWidth', 2, 'DisplayName', 'Restricción c(x) \leq 0');
    
    % Dibujar la trayectoria capturada
    plot(historial_x(:,1), historial_x(:,2), 'k.-', 'LineWidth', 1.5, 'MarkerSize', 10, 'DisplayName', 'Trayectoria');
    
    % Dibujar punto de inicio y fin
    plot(x0(1), x0(2), 'mo', 'MarkerSize', 8, 'MarkerFaceColor', 'm', 'DisplayName', 'Inicio x_0');
    plot(x_opt(1), x_opt(2), 'p', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k', 'DisplayName', 'Óptimo x^*');
    
    title(nombres{i}, 'FontSize', 10);
    xlabel('x_1'); ylabel('x_2');
    if i == 1; legend('Location', 'southwest', 'FontSize', 8); end
    drawnow;
end

% =========================================================================
% FUNCIÓN LOCAL: Captura la posición en cada iteración del solver
% (Debe permanecer al final del archivo)
% =========================================================================
function stop = rutina_captura(x, optimValues, state)
    global historial_x;
    stop = false;
    if isequal(state, 'iter') || isequal(state, 'init')
        % Añadimos el punto actual como una nueva fila
        historial_x = [historial_x; x(:)']; 
    end
end
