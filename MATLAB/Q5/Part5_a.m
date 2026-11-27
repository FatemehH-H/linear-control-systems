% Nominal Parameters
M = 300;
m = 50;
D = 1000;

k1_nom = 15000;
k2_nom = 150000;

% Define ±5% uncertain parameters
k1 = ureal('k1', k1_nom, 'Percentage', 5);
k2 = ureal('k2', k2_nom, 'Percentage', 5);
% State matrix
A = [0 0 1 0;
     0 0 0 1;
     -k1/M   k1/M    -D/M    D/M;
      k1/m  -(k1+k2)/m  D/m   -D/m];

B = [0; 0; 1/M; -1/m];       % Control input
W = [0; 0; 0; k2/m];         % Disturbance input

C = [-k1/M  k1/M  -D/M  D/M];
Du = 1/M;
Dw = 0;
Gunc_ss = ss(A, B, C, Du);
Hunc_ss = ss(A, W, C, Dw);
Gunc = tf(Gunc_ss);
Hunc = tf(Hunc_ss);
G_nom = tf(usubs(Gunc));
H_nom = tf(usubs(Hunc));

disp('Nominal G(s):')
G_nom

disp('Nominal H(s):')
H_nom
