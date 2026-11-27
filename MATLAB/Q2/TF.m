% Parameters from Table 1
M = 300;       % Sprung mass (kg)
m = 50;        % Unsprung mass (kg)
k1 = 15000;    % Suspension stiffness (N/m)
D = 1000;      % Suspension damping (N*s/m)
k2 = 150000;   % Tire stiffness (N/m)
	
% State-Space Matrices definition
% x = [x1; x2; v1; v2]
A = [0, 0, 1, 0;
0, 0, 0, 1;
-k1/M, k1/M, -D/M, D/M;
k1/m, -(k1+k2)/m, D/m, -D/m];
	
B = [0; 0; 1/M; -1/m];          % Input matrix for u
W = [0; 0; 0; k2/m];            % Input matrix for disturbance yr
C = [-k1/M, k1/M, -D/M, D/M];   % Output matrix (Acceleration)
Du = 1/M;                       % Feedthrough for u
Dw = 0;                         % Feedthrough for yr
	
% Create State-Space Systems
sys_G = ss(A, B, C, Du);
sys_H = ss(A, W, C, Dw);
	
% Display Transfer Functions
tf(sys_G)
tf(sys_H)