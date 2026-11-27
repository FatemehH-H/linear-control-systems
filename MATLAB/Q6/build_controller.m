% 1. Define Input Types
% The controller takes two inputs: y_acc (scalar double) and y_pos (scalar double).
% We provide example values (0.0) so Coder knows the data type and size.
input_args = {0.0, 0.0};

% 2. Configure Code Generation
% We generate a 'mex' function to allow verification within MATLAB.
cfg = coder.config('mex');
cfg.GenerateReport = true;       % Generate HTML report for inspection
cfg.EnableVariableSizing = false; % Embedded code usually requires fixed sizes
cfg.IntegrityChecks = true;      % Detect memory issues during testing
cfg.SaturateOnIntegerOverflow = true;

% 3. Generate Code
% Command: codegen function_name -config cfg -args {inputs}
disp('Generating C code and MEX function...');
codegen -config cfg suspension_controller -args input_args

disp('Code generation complete. MEX file created.');