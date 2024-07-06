# Closed-Loop-State-Sensitivity-CLSS

## Name
Closed-loop-State-Sensitivity-CLSS

## Description
This project houses an example that shows how the closed-loop state sensitivity approach can be used to compute "tubes" centered around the nominal evolution of the state. These tubes represent the effect of the uncertainity of model parameters and initial states on the nominal prediction of the robot behavior. 

## Dependancies

This project depends on Matlab & Casadi, It was developed and tested using Matlab 2021b and Casadi v3.5. (It was later tested on Casadi v3.6.5)

Install Matlab via their website: https://nl.mathworks.com/products/matlab.html

Install Casadi via their website: https://web.casadi.org/get/

## Usage

* open the closed-loop-state-sensitivity-clss project folder 
* run the init_proj.m script inorder to add the necessary folders to the matlab path 
* run the run_code_gen.m inorder to prepare the Casadi functions which will be later run for propagating the robot and sensitivity dynamics 

* Now, you can run the trajectory examples and inspect the produced tubes. This is done by running the CLSS_example.m . You will be asked for the robot initial position and final position. The trajectory will be simulated and the tubes computed and ploted. 

* Below you find an example of the Matlab terminal for 1 instance of the test
-----------------------------------------------------------------------------

Enter uav initial position 
[1;0;2]

Enter uav final position 
[1.2;0.5;3]

Starting test...
Propagating Uncertainity Along Trajectory ...
Done. Time elapsed in seconds
    0.0550

Saving Data for Processing and Plotting
Done
 
Evaluating 500 Monte Carlo Samples for testing
Done
 
Generating Plots
Done

------------------------------------------------------------------



* Note: As long as you dont clear the workspace, you can re-run CLSS_example.m from arbitrary initial and final positons

* The prediction horizion is defined in scenario/ValidateFrameworkScenario.m 
** data.T := prediction horizon 
** data.dt := simulation time-step
If you change those variables, you need to re-run run_code_gen.m

## Authors and acknowledgment
TBD

## License
TBD
