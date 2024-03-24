clearvars -except SimDynamics SimSensitivityDynamics
clc
%% 
disp('Starting test...')
disp('Propagating Uncertainity Along Trajectory ...')
run('simulate_sensitivities_totalTubes.m')
%%
pause(2)
disp('Evaluating 100 Monte Carlo Samples for testing')
run('tests/validateTubes_sim/MonteCarloSamples.m')
disp('done')
pause(2)
%%
disp('Calculate Statistics')
run('tests/validateTubes_sim/stats.m')
pause(2)
%%
disp('Generate Plots')
run('tests/validateTubes_sim/visualize_results.m')
%%