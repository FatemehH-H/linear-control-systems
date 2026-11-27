% Define the System Parameters from Table 1
M = 300;       % Sprung mass (kg)
m = 50;        % Unsprung mass (kg)
k1 = 15000;    % Suspension stiffness (N/m)
D = 1000;      % Suspension damping (N*s/m)
k2 = 150000;   % Tire stiffness (N/m)

% Define the State-Space Matrices for G(s) (Input u -> Output y)
% x = [x1; x2; v1; v2]
% y = Sprung Mass Acceleration (x1_ddot)

A = [0, 0, 1, 0;
     0, 0, 0, 1;
    -k1/M, k1/M, -D/M, D/M;
     k1/m, -(k1+k2)/m, D/m, -D/m];

B = [0; 
     0; 
     1/M; 
    -1/m];

C = [-k1/M, k1/M, -D/M, D/M];

Du = 1/M;

% Create the State-Space System
sys_G = ss(A, B, C, Du);

% Generate the Pole-Zero Map
figure;
pzmap(sys_G);
grid on;
title('Pole-Zero Map of G(s) (Quarter-Car Model)');
