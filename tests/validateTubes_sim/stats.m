%% Initialization & loading data

N_runs = 100;
%load('data/tube_validation_exp/estimated_sens_data_nu_ellipsoid_PID.mat');
%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID.mat');
%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID_unscaled.mat');

data = ValidateFrameworkScenario(pi,pf);
params_n = data.params_nominal;
idx_up = data.idx_up;
runlen = size(X_runs,2);

%% compute tube prediction errors

delta_q = (full(x_upper(:,2:end)) - X_runs(:,1:end-1,1));
position_tube_error = zeros(N_runs,runlen);
orientation_tube_error = zeros(N_runs,runlen);

position_tube_error_cell=[];
orientation_tube_error_cell=[];

for i=2:N_runs
    delta_q_i = abs(X_runs(:,1:end-1,1) - X_runs(:,1:end-1,i));
    for t=1:runlen-1
        p_v = norm(delta_q(1:3,t));
        eta_v = norm(delta_q(4:6,t));
        p_v_i = norm(delta_q_i(1:3,t));
        eta_v_i = norm(delta_q_i(4:6,t));

        e_delta_p = p_v_i - p_v;
        e_delta_eta = eta_v_i - eta_v;

        if e_delta_p > 0.0
            position_tube_error(i,t) = e_delta_p;
            position_tube_error_cell=[position_tube_error_cell e_delta_p];

        end
        if e_delta_eta > 0.0
            orientation_tube_error(i,t) = e_delta_eta;
            orientation_tube_error_cell=[orientation_tube_error_cell e_delta_eta];

        end

    end
end

%% compute mean and max values over entire table
max_e_p_tube = max(position_tube_error,[],"all");
mean_e_p_tube = mean(position_tube_error,"all");

orientation_tube_error = rad2deg(orientation_tube_error);
max_e_eta_tube = (max(orientation_tube_error,[],"all"));
mean_e_eta_tube = (mean(orientation_tube_error,"all"));

disp('For the trajectories that exit the tube at least once')

disp('The maximum position error norm is')
disp(max_e_p_tube)

disp('The maximum orientation (r-p-y) error norm in degrees is')
disp(max_e_eta_tube)


%% compute mean values over the values that are out of the tube
mean_e_p_tube = mean(position_tube_error_cell,"all");
mean_e_eta_tube = mean(orientation_tube_error_cell,"all");

disp('The mean position error norm is')
disp(mean_e_p_tube)

disp('The mean orientation (r-p-y) error norm in degrees')
disp(mean_e_eta_tube)


%% percentage of position trajectory in the tube 
POSITION_VIOLATION = ones(N_runs,1);
ORIENTATION_VIOLATION = ones(N_runs,1);

for i=1:N_runs
    v = nonzeros(position_tube_error(i,:));

    if isempty(v)
        POSITION_VIOLATION(i) = 0;
    end
    v = nonzeros(orientation_tube_error(i,:));

    if isempty(v)
        ORIENTATION_VIOLATION(i) = 0;
    end
    
end

num_pos_violations = size(nonzeros(POSITION_VIOLATION),1);
num_ori_violations = size(nonzeros(ORIENTATION_VIOLATION),1);

disp('Percentage of Position Trajectories that are completely encapsulated within the tube')
disp(100 - num_pos_violations)

disp('Percentage of Orientation Trajectories that are completely encapsulated within the tube')
disp(100 - num_ori_violations)



