function dx = Opamp(t, x)
% Parámetros del circuito

R = 1000;        % Resistencia 
C = 1e-7;        % Capacitor 

Vin = 1;         % Escalon unitario

% 2 estados
dx = zeros(2,1);

% x1punto = x2
dx(1) = x(2);

% x2punto (segunda derivada)
dx(2) =   2.5*Vin/(R^2*C^2) - 0.5*x(2)/(R*C) - x(1)/(R^2*C^2) ;

end