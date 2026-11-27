# Design and Control of a Vehicle Active Suspension System

![Project banner](images/banner.png)

A Linear Control Systems project focused on modeling and controlling a vehicle quarter-car active suspension system using MATLAB and Simulink/Simscape.

## Project scope

- Comparison of passive, semi-active, and fully active suspension architectures.
- Quarter-car modeling, equations of motion, state-space representation, and transfer functions.
- Open-loop simulation and pole-zero analysis.
- PID feedback control for the quarter-car model.
- Feedforward disturbance compensation and practical road-disturbance estimation.
- Robustness evaluation under measurement noise and suspension/tire stiffness uncertainty.
- MATLAB Coder/MEX workflow for controller implementation and numerical verification.

The report specifies the nominal quarter-car parameters as \(M=300\,\mathrm{kg}\), \(m=50\,\mathrm{kg}\), \(k_1=15000\,\mathrm{N/m}\), \(D=1000\,\mathrm{N\,s/m}\), and \(k_2=150000\,\mathrm{N/m}\).

## Repository structure

```text
Linear-Control-Systems/
├── README.md
├── report/
│   └── Linear_Control_Systems_Project_Report.pdf
├── MATLAB/
│   ├── Q2/
│   ├── Q3/
│   ├── Q4/
│   ├── Q5/
│   └── Q6/
│       ├── build_controller.m
│       ├── suspension_controller.m
│       ├── verify_controller.m
│       └── prebuilt/windows/
└── images/
    ├── banner.png
    └── simulation figures extracted from the report
```

## Software requirements

- MATLAB
- Control System Toolbox
- Simulink and Simscape
- Robust Control Toolbox for the uncertainty model in Q5 (`ureal`, `usubs`)
- MATLAB Coder for the Q6 code-generation workflow

Exact compatibility depends on the MATLAB release and installed toolboxes.

## Running the project

1. Open MATLAB and set this repository as the working directory.
2. Add the MATLAB source folders to the path:

   ```matlab
   addpath(genpath('MATLAB'))
   ```

3. For the Q2 transfer-function setup, run:

   ```matlab
   run('MATLAB/Q2/TF.m')
   ```

4. Open the `.slx` models in the corresponding Q2–Q5 folders using Simulink.
5. The Q3 pole-zero script uses `sys_G` created by `Q2/TF.m`; run the Q2 setup first in the same MATLAB session.

## Important compatibility notes

- In the submitted Q6 files, `suspension_controller.m` declares three inputs (`y`, `r`, `yr_hat`), while `build_controller.m` and `verify_controller.m` call the controller with two inputs. Make the function signature and its call sites consistent before running the Q6 code-generation/verification workflow. The submitted source has been preserved rather than silently modified.
- The included `suspension_controller_mex.mexw64` is a Windows MEX binary. It will not run natively on macOS. On macOS, regenerate the MEX file locally with MATLAB Coder.
- `Q5/Part5_a.m` requires Robust Control Toolbox.
- The Q2 model filename `Simlink_model.slx` is retained as supplied.

## Simulation gallery

![Open-loop quarter-car response](images/open_loop_response.png)

![Closed-loop response with PID control](images/closed_loop_response.png)

![Closed-loop Simulink model](images/closed_loop_simulink_model.png)

![Feedback-only response](images/feedback_only_response.png)

![Response with disturbance compensation](images/disturbance_compensation_response.png)

![Measurement-noise response](images/measurement_noise_response.png)

![Response under uncertainty in suspension stiffness k1](images/k1_uncertainty_response.png)

![Response under uncertainty in tire stiffness k2](images/k2_uncertainty_response.png)

![Combined noise and uncertainty response](images/combined_noise_uncertainty_response.png)

## Notes

The report and original MATLAB/Simulink files are included. Simulation figures in the README are taken from the submitted report; the models have not been re-run as part of this packaging step.
