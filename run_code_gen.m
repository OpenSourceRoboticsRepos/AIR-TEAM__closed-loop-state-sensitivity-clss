%%

clc
cd('code_gen/')

%%
pi = [];
pf = [];

%%
disp('Preparing Casadi Functions to be used for Monte-Carlo Simulations')
disp('This might take a few minutes')

run('CLSS_computations.m')
clearvars -except SimSensitivityDynamics pi pf
run('RobotDynamicsSim_computations.m')
clearvars -except SimDynamics SimSensitivityDynamics pi pf

cd('..')
disp('done ... ')

disp('You can now run CLSS_example.m ')

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%