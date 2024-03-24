%%
clc
cd('code_gen/')

disp('Preparing Casadi Functions to be used for Monte-Carlo Simulations')
disp('This might take a few minutes')

run('CLSS_computations.m')
clearvars -except SimSensitivityDynamics
run('RobotDynamicsSim_computations.m')
clearvars -except SimDynamics SimSensitivityDynamics

cd('..')
disp('done ... ')

disp('You can now run CLSS_example.m ')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%