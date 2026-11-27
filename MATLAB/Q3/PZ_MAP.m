% 1. Define the PID Controller K(s)
Kp = 10000;
Ki = 5000;
Kd = 500;
K_s = pid(Kp, Ki, Kd);

% 2. Define the Closed-Loop System T(s)
% Feedback structure: T = (G*K) / (1 + G*K)
% Note: This is the Reference-to-Output transfer function
sys_CL = feedback(sys_G * K_s, 1);

% 3. Analyze Poles
p_cl = pole(sys_CL);
disp('Closed-Loop Poles:');
disp(p_cl);

% 4. Plot Pole-Zero Map
figure;
pzmap(sys_CL);
sgrid; % Adds damping and freq grid lines
title('Pole-Zero Map of Closed-Loop System (with PID)');
