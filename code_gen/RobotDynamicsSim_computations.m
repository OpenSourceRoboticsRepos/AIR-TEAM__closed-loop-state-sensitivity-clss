%% Add Relevant Libraries
import casadi.*
%% Start timer 
disp('Creating Symbolic Robot Dynamics Rollout ...')
tic
%% Create Casadi Functions for robot dynamics 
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
x_0 = SX.sym('x_0',nx,1);
x0 = x_0;
csi0 = SX.zeros(ncsi,1);
PI_0 = SX.zeros(nx,np_u);
PI_csi_0 = SX.zeros(ncsi,np_u);
PSI_0 = SX.eye(nx);
PSIcsi_0 = SX.sym('PSIcsi_0',ncsi,nx);
PSI_csi_0 = PSIcsi_0;
params_n = SX.sym('params_n',np,1);
params_c = SX.sym('params_c',np,1);

W_pi =  SX.sym('W_pi',np_u,np_u);
W_psi =  SX.sym('W_psi',nx_u,nx_u);
K = SX.sym('K',ng,1);
x_obs =  SX.sym('x_obs',3,1);
p_i =  SX.sym('p_i',3,1);
p_f =  SX.sym('p_f',3,1);

%% Get scenario specific data

% simulation parameters
data = ValidateFrameworkScenario(pi,pf);
T = data.T;
dt = data.dt;

%load trajectory ( polynomial coefficients)
ax = SX.sym('ax',8,1);
ay = SX.sym('ay',8,1);
az = SX.sym('az',8,1);
aroll = SX.sym('aroll',8,1);
apitch = SX.sym('apitch',8,1);
ayaw = SX.sym('ayaw',8,1);
T_traj = SX.sym('T_traj');

a = [ax ay az aroll apitch ayaw];



%% Prepare simulaton
N =  T/dt;
time = [];
t = 0;
EP = 0;
time = [time t];

u_evo = [];

x_evo = [];
x_evo = [x_evo x0];

y_evo = [];

for i=1:N
    
    %%computing reference signal
    r_i = referenceGenerator(p_i,p_f,t,T_traj,a);

    %%computing control input 
    g_i = f_csi(x0,csi0,r_i,params_c);
    u_i = u(x0,csi0,r_i,params_c,K);

    csi_i = csi0 + g_i*dt;
    u_evo = [u_evo u_i];

    %%computing the state dynamics with input u_i
    xdt = f(x0,params_n,u_i);
    x_i = x0 + xdt*dt;
    x_evo = [x_evo x_i];

    %%compute different output functions
    h = y(x_i,params_n,x_obs);
    y_evo = [y_evo h];
 
    %updating variable 
    t = t + dt;
    x0 = x_i;
    csi0 = csi_i;

    time = [time t];
end
val = toc;
disp('Done, Time elapsed in seconds ')
disp(val)

disp('Creating Casadi Function for Dynamics Rollout')
tic
SimDynamics = Function('SimDynamics',{x_0,params_n,params_c,K,x_obs,p_i,p_f,a,T_traj},...
{x_evo,u_evo,y_evo});
val = toc;
disp('Done, Time elapsed in seconds ')
disp(val)

%% Uncomment if you wish to save the Casadi function to disk
%tic 
%SimDynamics.save('SimDynamics.casadi')
%toc 







