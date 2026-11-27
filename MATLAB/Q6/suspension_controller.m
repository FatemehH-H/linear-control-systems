function u = suspension_controller(y, r, yr_hat)

%#codegen

% Controller gains
Kp = 10000;
Ki = 5000;
Kd_pid = 500;

% Persistent variables for integral and derivative
persistent e_prev integral
if isempty(e_prev)
    e_prev = 0;
    integral = 0;
end

Ts = 0.001;   % Sampling time

% Error
e = r - y;

% Integral term
integral = integral + e * Ts;

% Derivative term
derivative = (e - e_prev) / Ts;

% PID control
u_fb = Kp*e + Ki*integral + Kd_pid*derivative;

% Disturbance compensation gain
Kd_ff = -0.2;  % (use your computed value)

% Total control
u = u_fb + Kd_ff * yr_hat;

% Update
e_prev = e;

end
