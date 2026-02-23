clear; clc;
% Espacio de Estados
% Vo = 0 V, Vo_punto = 0 V/s

T = [0 0.01]; % Tiempo de 0 a 0.01 s

% Condiciones iniciales
Vo0 = 0;         
Vo_dot0 = 0;     
x0 = [Vo0; Vo_dot0]; % [Vo; Vo_punto]

% Llamar al ODE
[t, x] = ode45(@Opamp, T, x0);

% Graficar  V_o
figure
plot(t, x(:,1), 'LineWidth', 1.5)
ylabel('Voltaje V_o (V)')
xlabel('Tiempo (s)')
title('Respuesta del Sistema (V_o)')
grid on