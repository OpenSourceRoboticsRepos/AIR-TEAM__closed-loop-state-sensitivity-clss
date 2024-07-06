%% Add Relevant Libraries
import casadi.*
%% Start timer 
disp('Creating Symbolic Sensitivity Dynamics Rollout ...')
tic
%% Create Casadi Functions for robot dynamics and sensitivity dynamics 
model = Tilthex();
f = model.dynamics;
y = model.output;
f_csi = model.controller_dynamics;
u = model.controller;
PI_dt = model.PI_dynamics;
PI_dt_csi = model.PI_csi_dynamics;
THETA = model.Theta;
PIY = model.PI_y_dynamics;
PSI_dt = model.PSI_dynamics;
PSI_dt_csi = model.PSI_csi_dynamics;
PHI = model.Phi;  
PSIY  = model.PSI_y_dynamics;
nx = model.dim.nx;
ncsi = model.dim.ncsi;
nu = model.dim.nu;
ng = model.dim.ng;
np = model.dim.np;
np_u = model.dim.np_u;
nx_u = model.dim.nx_u;

%% Symbolic Initializations 

% state and controller state intializations
x_0 = SX.sym('x_0',nx,1);
x0 = x_0;
csi0 = SX.zeros(ncsi,1);

% state sensitivity initializations 
PI_0 = SX.zeros(nx,np_u);
PI_csi_0 = SX.zeros(ncsi,np_u);
PSI_0 = SX.eye(nx);
PSIcsi_0 = SX.sym('PSIcsi_0',ncsi,nx);
PSI_csi_0 = PSIcsi_0;

% system nominal paramerters 
params_n = SX.sym('params_n',np,1);

% parameter ellipsoid kernel matrix 
W_pi =  SX.sym('W_pi',np_u,np_u);
W_psi =  SX.sym('W_psi',nx_u,nx_u);

% controller gains
K = SX.sym('K',ng,1);

% obstacle avoidance scenario specific variables 
x_obs =  SX.sym('x_obs',3,1);
p_i =  SX.sym('p_i',3,1);
p_f =  SX.sym('p_f',3,1);


%% Get scenario specific data
data = ValidateFrameworkScenario(pi,pf);
T = data.T;
dt = data.dt;

%Reference trajectory (symbolic polynomial coefficients ) 
ax = SX.sym('ax',8,1);
ay = SX.sym('ay',8,1);
az = SX.sym('az',8,1);
aroll = SX.sym('aroll',8,1);
apitch = SX.sym('apitch',8,1);
ayaw = SX.sym('ayaw',8,1);
T_traj = SX.sym('T_traj');

a = [ax ay az aroll apitch ayaw];

%% Prepare Simulaton

N =  T/dt;
time = [];
t = 0;
EP = 0;
time = [time t];

u_evo = [];

x_evo = [];
x_evo = [x_evo x0];

y_evo = [];

PI_evo = [];
PI_evo = [PI_evo PI_0];

PSI_evo = [];
PSI_evo = [PSI_evo PSI_0];

u_tube_pi = [];
x_tube_pi = [];
y_tube_pi = [];

u_tube_psi = [];
x_tube_psi = [];
y_tube_psi = [];

%% Sensitivity Simulation loop
for i=1:N
    
    %%computing reference signal
    r_i = referenceGenerator(p_i,p_f,t,T_traj,a);

    %%computing control input 
    g_i = f_csi(x0,csi0,r_i,params_n);
    u_i = u(x0,csi0,r_i,params_n,K);

    csi_i = csi0 + g_i*dt;
    u_evo = [u_evo u_i];

    %%computing the state dynamics with input u_i
    xdt = f(x0,params_n,u_i);
    x_i = x0 + xdt*dt;
    x_evo = [x_evo x_i];


    %%compute different output functions 
    coef_tau = params_n(9);
    pw = sum(coef_tau*(sqrt(u_i).*u_i));
    EP = EP + pw*dt;
    h = y(x_i,params_n,x_obs);
    y_evo = [y_evo h];


    %%compute the sensitivity dynamics
    PIdt = PI_dt(x0,csi0,PI_0,PI_csi_0,r_i,params_n,params_n,K,u_i);
    PIdtcsi = PI_dt_csi(x0,csi0,PI_0,PI_csi_0,r_i,params_n,params_n,K,u_i);
    PSIdt = PSI_dt(x0,csi0,PSI_0,PSI_csi_0,r_i,params_n,params_n,K,u_i);
    PSIdtcsi = PSI_dt_csi(x0,csi0,PSI_0,PSI_csi_0,r_i,params_n,params_n,K,u_i);
    Th = THETA(x0,csi0,PI_0,PI_csi_0,r_i,params_n,params_n,K,u_i);
    phi = PHI(x0,csi0,PSI_0,PSI_csi_0,r_i,params_n,params_n,K,u_i); 
    PIy = PIY(x0,params_n,params_n,x_obs,PI_0);
    PSIy = PSIY(x0,params_n,params_n,x_obs,PSI_0);
    
    %Sensitivity Integration with ODE1
    PI_i = PI_0 + PIdt*dt;
    PIcsi_i = PI_csi_0 + PIdtcsi*dt;
    PSI_i = PSI_0 + PSIdt*dt;
    PSIcsi_i = PSI_csi_0 + PSIdtcsi*dt;

    %updating variable 
    t = t + dt;
    x0 = x_i;
    csi0 = csi_i;
    PI_0 = PI_i;
    PI_csi_0 = PIcsi_i;
    PI_evo = [PI_evo;PI_0];
    PSI_csi_0 = PSIcsi_i;
    PSI_0 = PSI_i;
    PSI_evo = [PSI_evo;PSI_0];
    
    %%tube computation
    y_bounds_pi_psi = computeTotalTubes(PIy,PSIy,W_pi,W_psi,[1 6],[1, np_u],[1, nx_u]);
    u_bounds_pi_psi = computeTotalTubes(Th,phi,W_pi,W_psi,[1 nu],[1, np_u],[1, nx_u]);
    x_bounds_pi_psi = computeTotalTubes(PI_i,PSI_i,W_pi,W_psi,[1 nx],[1, np_u],[1, nx_u]);

%     y_bounds_pi_psi = l_inf_computeTotalTubes(PIy,PSIy,W_pi,W_psi,[1 6],[1, np_u],[1, nx_u]);
%     u_bounds_pi_psi = l_inf_computeTotalTubes(Th,phi,W_pi,W_psi,[1 nu],[1, np_u],[1, nx_u]);
%     x_bounds_pi_psi = l_inf_computeTotalTubes(PI_i,PSI_i,W_pi,W_psi,[1 nx],[1, np_u],[1, nx_u]);


    y_tube_pi = [y_tube_pi y_bounds_pi_psi];
    u_tube_pi = [u_tube_pi u_bounds_pi_psi];
    x_tube_pi = [x_tube_pi x_bounds_pi_psi];

    time = [time t];
end
val = toc;
disp('Done, Time elapsed in seconds ')
disp(val)


disp('Creating Casadi Function for Sensivity Rollout')
tic
SimSensitivityDynamics = Function('SimSensitivityDynamics',{x_0,PSIcsi_0,params_n,W_pi,W_psi,K,x_obs,p_i,p_f,a,T_traj},...
{x_evo,u_evo,y_evo,PI_evo,PSI_evo,y_tube_pi,u_tube_pi,x_tube_pi});
val = toc;
disp('Done, Time elapsed in seconds ')
disp(val)

%% Uncomment if you wish to save the Casadi function to disk
%tic 
%SimSensitivityDynamics.save('SimSensitivityDynamics.casadi')
%toc 







