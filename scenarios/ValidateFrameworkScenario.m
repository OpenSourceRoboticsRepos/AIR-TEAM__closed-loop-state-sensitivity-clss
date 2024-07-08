function data = ValidateFrameworkScenario(pi,pf)

    %% robot nominal physical parameters
    %%tilthex parameters
    uav_mass = 2.23; 
    r_v = [0.005;-0.015;0.0];
    object_mass = 0.0;
    r_o = [0.0;0.0;0.0];
    r_vo = (uav_mass*r_v + object_mass*r_o)./(uav_mass + object_mass);
    Ix = 2.07e-2;
    Iy = 2.10e-2;
    Iz = 3.6235401e-2;
    uav_inertia = diag([Ix;Iy;Iz]);
    alpha_angle = deg2rad(20);
    coef_f = 11.5e-4;
    coef_tau = 0.000023884;
    lprop = 0.4;
    com_off = r_vo; % com_off from geometric center

    p0 = [uav_mass;...
        object_mass;...
        coef_f*ones(6,1);...
        coef_tau*ones(6,1);...
        lprop;...
        alpha_angle*ones(6,1);...
        Ix;Iy;Iz;...
        com_off;0;0;0;0;0;0];  

%     idx_up = [1;25;26;27;3;4;5;6;7;8;...
%               9;10;11;12;13;14;...
%               16;17;18;19;20;21];

    idx_up = [1;25;26;27];

%      idx_up = [1;25;26;27;3;4;5;6;7;8;...
%                16;17;18;19;20;21];
        
    %% controller gains
    K = [12;8;12;7;7;6;10;10;10;200;200;150;50;50;50;80;80;80]; %PID

    %% system dimensions
    nx = 12;
    np_u = size(idx_up,1); 
    ncsi = 6;

    %% initial conditions
    PI_0 = zeros(nx,np_u);
    PIcsi_0 = zeros(ncsi,np_u);
    PSI_0 = eye(nx);
    PSIcsi_0 = zeros(ncsi,nx);
    %x0 = [-0.28;0.92;0.6;0;0;0;0;0;0;0;0;0];
    x0 = [pi;0;0;0;0;0;0;0;0;0];
    csi0 = [0;0;0;0;0;0];
    br_pi = x0(1:3);
    %br_pf = [1.18;-0.99;1.0];
    br_pf = pf;

    %load('ramflightlab_tube_valid.mat');
    %load('ramflightlab_payload_obstacle_robust_rep2.mat')
    
    %load('/home/amr/workspace/AIR-TEAM/closed-loop-state-sensitivity-clss/test_trajectory.mat')
    %load('/home/amr/workspace/AIR-TEAM/closed-loop-state-sensitivity-clss/test_trajectory_robust.mat')

    a0 = [0;0;6;-15;10;0;0;0];
    a = [a0 a0 a0 zeros(8,1) zeros(8,1) zeros(8,1)];
    data.T_traj = 3;

    %a = [ax_traj ay_traj az_traj aroll_traj apitch_traj ayaw_traj];
    %data.T_traj = T_opt;
    
    %% Uncertainity ranges 

%     range_p = [0.2230;...
%                 0.01;0.01;0.01;...
%                 1.15e-4*ones(6,1);...
%                 2.3884e-06*ones(6,1);...
%                 deg2rad(2)*ones(6,1)];

%     range_p = [0.2230;...
%                 0.01;0.01;0.01;...
%                 1.15e-4*ones(6,1);...
%                 deg2rad(2)*ones(6,1)];

    range_p = [0.2230;...
               0.01;0.01;0.01];


    W_pi  = diag(range_p).^2;

%     range_x0 = [0.2;0.2;0.2;...
%         deg2rad(2);deg2rad(2);deg2rad(2)];

    range_x0 = [0.1;0.1;0.1];
    
    W_psi  = diag(range_x0).^2;

    
    %% Reference Trajectory 
    data.T = 3;
    data.dt = 0.01;
    

    %% load op data structure
    data.state_ic = x0;
    data.PI_ic = PI_0;
    data.PI_csi_ic = PIcsi_0;
    data.PSI_ic = PSI_0;
    data.PSI_csi_ic = PSIcsi_0;
    data.params_nominal = p0;
    data.params_delta = W_pi;
    data.x0_delta = W_psi;
    data.controller_gains = K;
    data.obstacle_position = [0;0;0];
    data.p_initial = br_pi;
    data.p_final = br_pf;
    data.idx_up = idx_up;
    data.G_v = WrenchMapGen(coef_tau*ones(6,1),coef_f*ones(6,1),alpha_angle*ones(6,1),0,lprop);
    p_c = [alpha_angle;coef_f;coef_tau;lprop];
    data.G_UAV = getfthexWmap(p_c);
    data.del_x0 = range_x0;
    data.del_p = range_p;
    data.W_pi = W_pi;
    data.W_psi = W_psi;
    data.csi0 = csi0;
    data.a = a;


end