% 1. Simulation Setup
Ts = 0.001;              % Sample Time (1 ms)
T_final = 10;            % Run for 10 seconds
time = 0:Ts:T_final;
N = length(time);

% Road Disturbance (Standard profile from project)
yr = 0.1 + 0.05*sin(10*time) + 0.02*cos(20*time);

% Plant Parameters (for a simple discrete simulation)
M = 300; m = 50; k1 = 15000; k2 = 150000; D = 1000;

% Storage for results
u_matlab = zeros(1, N);
u_mex    = zeros(1, N);

% 2. Simulation 1: Original MATLAB Controller 
disp('Running simulation with MATLAB controller...');

% Reset persistent variables in the function
clear suspension_controller; 

% Initial States [x1; x2; v1; v2]
x = [0; 0; 0; 0]; 

for k = 1:N
    % A. Measurements (Simplified Plant Model)
    % y_pos = x1
    y_pos = x(1);
    
    % y_acc = (1/M) * (-k1(x1-x2) - D(v1-v2) + u)
    % Note: Using previous step's u for this calculation step
    if k > 1
        u_prev = u_matlab(k-1);
    else
        u_prev = 0;
    end
    
    spring_force = k1 * (x(1) - x(2));
    damper_force = D * (x(3) - x(4));
    y_acc = (1/M) * (-spring_force - damper_force + u_prev);
    
    % B. Call Controller (MATLAB)
    u_val = suspension_controller(y_acc, y_pos);
    u_matlab(k) = u_val;
    
    % C. Update Plant Physics (Forward Euler Integration)
    % Forces
    F_susp = spring_force + damper_force - u_val;
    F_tire = k2 * (x(2) - yr(k));
    
    acc_1 = (-F_susp) / M;
    acc_2 = (F_susp - F_tire) / m;
    
    % Update Velocity and Position
    x(3) = x(3) + acc_1 * Ts; % v1
    x(4) = x(4) + acc_2 * Ts; % v2
    x(1) = x(1) + x(3) * Ts;  % x1
    x(2) = x(2) + x(4) * Ts;  % x2
end

% 3. Simulation 2: Generated MEX Controller
disp('Running simulation with MEX controller...');

% Reset persistent variables in the MEX function
clear suspension_controller_mex; 

% Reset States
x = [0; 0; 0; 0]; 

for k = 1:N
    % A. Measurements
    y_pos = x(1);
    
    if k > 1
        u_prev = u_mex(k-1);
    else
        u_prev = 0;
    end
    
    spring_force = k1 * (x(1) - x(2));
    damper_force = D * (x(3) - x(4));
    y_acc = (1/M) * (-spring_force - damper_force + u_prev);
    
    % B. Call Controller (MEX)
    % THIS IS THE ONLY DIFFERENCE: Calling the _mex function
    u_val = suspension_controller_mex(y_acc, y_pos);
    u_mex(k) = u_val;
    
    % C. Update Plant Physics
    F_susp = spring_force + damper_force - u_val;
    F_tire = k2 * (x(2) - yr(k));
    acc_1 = (-F_susp) / M;
    acc_2 = (F_susp - F_tire) / m;
    x(3) = x(3) + acc_1 * Ts;
    x(4) = x(4) + acc_2 * Ts;
    x(1) = x(1) + x(3) * Ts;
    x(2) = x(2) + x(4) * Ts;
end

% 4. Compare Results 
error_signal = abs(u_matlab - u_mex);
max_error = max(error_signal);

fprintf('Maximum Absolute Error: %e\n', max_error);

if max_error <= 1e-12
    disp('SUCCESS: Numerical verification passed.');
else
    disp('WARNING: Numerical discrepancy detected.');
end
