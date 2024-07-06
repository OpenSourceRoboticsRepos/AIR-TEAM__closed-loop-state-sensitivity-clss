%% Add Relevant Libraries
import casadi.*

%% Initializations 
% Enter specific scenario, num_of_runs
% parameter range to check
data = ValidateFrameworkScenario(pi,pf);
N_runs = 500;

range_mat = diag(data.del_p);
range_mat_x0 = diag(data.del_x0);
%range_mat_x0 = diag([0.05;0.05;0.05]);

range_vec = [data.del_p;data.del_x0];

SCALE_TO_ELLIPSOID = 0;

% simulation parameters
T = data.T;
dt = data.dt;
N = T/dt;

x0_n  = data.state_ic;
PI_0 = data.PI_ic;
PI_csi_0 = data.PI_csi_ic;
PSI_0 = data.PSI_ic;
PSI_csi_0 = data.PSI_csi_ic;
params_n = data.params_nominal;
W_pi = data.params_delta;
W_psi = data.x0_delta;
K = data.controller_gains;
x_obs =  data.obstacle_position;
p_i = data.p_initial;
p_f = data.p_final;
idx_up = data.idx_up;
a0 = data.a;
T_traj = data.T_traj;

%% Load Desired Trajectory
%load('ramflightlab_tube_valid.mat');
%load('ramflightlab_payload_obstacle_robust_rep2.mat')
%a = [ax_traj ay_traj az_traj aroll_traj apitch_traj ayaw_traj];
a  = a0;
%% Simulation 
delta_p = [];
delta_x_ic = [];
nu_mat = [];

X_runs = zeros(12,N+1,N_runs);
U_runs = zeros(6,N,N_runs);
y_runs = zeros(6,N,N_runs);

for i=1:N_runs

    % sample params from uniform params_distrib
%     delta = sample_unifromDist(range_mat);
%      delta_x0 = sample_unifromDist(range_mat_x0);
%      nu = delta_x0;
%     nu = [delta;delta_x0];

    point = sample_ellipsoid(range_vec,params_n,idx_up);
    nu = point;

   % nu_ellipsoid_matrix = blkdiag(range_mat,range_mat_x0);
   % nu_ellipsoid_matrix = blkdiag(range_mat_x0);

    % scaling down the pertubation such that 
    % they lie within the ellipsoid
    if SCALE_TO_ELLIPSOID
        
        r = nu'*inv(nu_ellipsoid_matrix.^2)*nu;
        if  r > 1
            nu = nu./sqrt(r);
        end
    end

    % save these perturbations 
%     delta_p = [delta_p ; delta'];
%     delta_x_ic = [delta_x_ic; delta_x0'];
%     nu_mat = [nu_mat; nu'];

    % apply them to params = params_n + delta_p_i
    params = params_n;
    x0 = x0_n;
    if i >= 2
        for j=1:size(idx_up,1)
            params(idx_up(j)) = params(idx_up(j)) + nu(j);
        end
        %x0 = x0_n + [delta_x0;0;0;0;0;0;0;0;0;0];
        x0 = x0_n + [nu(5:7);0;0;0;0;0;0;0;0;0];
        %x0 = x0_n + [nu;0;0;0;0;0;0;0;0;0];


    end
    params_c =  params_n;

    % simulate 
    [x_evo,u_evo,y_evo] = ...
    SimDynamics(x0,params,params_c,K,x_obs,p_i,p_f,a,T_traj);

    X_runs(:,:,i) = full(x_evo);
    U_runs(:,:,i) = full(u_evo);
    y_runs(:,:,i) = full(y_evo);

end