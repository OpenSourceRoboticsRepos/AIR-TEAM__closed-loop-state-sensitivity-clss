import casadi.*

%% Import Scenario
data = ValidateFrameworkScenario();
x0  = data.state_ic;
PI_0 = data.PI_ic;
PI_csi_0 = data.PI_csi_ic;
PSI_0 = data.PSI_ic;
PSI_csi_0 = data.PSI_csi_ic;
params_n = data.params_nominal;
W_pi = data.W_pi;
W_psi = data.W_psi;
K = data.controller_gains;
x_obs =  data.obstacle_position;
p_i = data.p_initial;
p_f = data.p_final;


%% Load Desired Trajectory
%load('ramflightlab_tube_valid.mat');
load('ramflightlab_payload_obstacle_robust_rep2.mat')
a = [ax_traj ay_traj az_traj aroll_traj apitch_traj ayaw_traj];

%% Load Dynamics simulation function
%tic
%SimSensitivityDynamics = Function.load('code_gen/SimSensitivityDynamics.casadi');
%toc

tic
[x_evo,u_evo,y_evo,PI_evo,PSI_evo,y_tube_pi,u_tube_pi,x_tube_pi] = ...
SimSensitivityDynamics(x0,PSI_csi_0,params_n,W_pi,W_psi,K,x_obs,p_i,p_f,a);
val = toc;
disp('done in')
disp(val);

disp('Saving Data for Processing and Plotting')
x_tube = x_tube_pi ;
u_tube = u_tube_pi ;

x_upper = [];
x_lower = [];
x_upper = [x_upper x_evo(:,1)];
x_lower = [x_lower x_evo(:,1)];
u_upper = [];
u_lower = [];

for i=1:size(u_evo,2)
    x_upper = [x_upper x_evo(:,i+1)+x_tube(:,i)];
    x_lower = [x_lower x_evo(:,i+1)-x_tube(:,i)];
    u_upper = [u_upper u_evo(:,i)+u_tube(:,i)];
    u_lower = [u_lower u_evo(:,i)-u_tube(:,i)];
end
disp('Done')


%save('data/predicted_tubes/temp_est_tubes.mat','x_upper','x_lower','u_upper','u_lower');


%save('data/tube_validation_exp/estimated_tubes.mat','x_upper','x_lower','u_upper','u_lower');
%save('data/inverse_sens_data/estimated_sens_data.mat','x_upper','x_lower','u_upper','u_lower','x_evo','PI_evo','PSI_evo');
%save('data/tube_validation_exp/estimated_sens_data_nu_ellipsoid_PID.mat','x_upper','x_lower','u_upper','u_lower','x_evo','PI_evo','PSI_evo');
%save('data/tube_validation_exp/double_check.mat','x_upper','x_lower','u_upper','u_lower','x_evo','PI_evo','PSI_evo');

