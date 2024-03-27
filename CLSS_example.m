clearvars -except SimDynamics SimSensitivityDynamics
clc
%% 
disp('Enter uav initial position ')
pi = input('');

disp('Enter uav final position ')
pf = input('');

disp('Starting test...')
disp('Propagating Uncertainity Along Trajectory ...')
run('simulate_sensitivities_totalTubes.m')
%%
disp(' ')
pause(2)
disp('Evaluating 100 Monte Carlo Samples for testing')
run('tests/validateTubes_sim/MonteCarloSamples.m')
disp('Done')
pause(2)
disp(' ')
%%
disp('Calculating Statistics')
disp(' ')
run('tests/validateTubes_sim/stats.m')
pause(2)
disp('Done')
disp(' ')
%%
disp('Generating Plots')
run('tests/validateTubes_sim/visualize_results.m')
disp('Done')
%%