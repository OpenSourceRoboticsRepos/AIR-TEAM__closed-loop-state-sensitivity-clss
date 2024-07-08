function robot = Tilthex()
    import casadi.*

    %% %%%%%%%%%%%%%%% Initialize Computations %%%%%%%%%%%%%%%%%%%%

    %%model dimensions
    nx = 12;
    nu = 6;
    np = 33;

    %%system states
    states   = SX.sym('states', nx, 1);
    p=states(1:3); % uav position
    rpy=states(4:6); % uav orientation parameterized using rpy
    v=states(7:9); % uav translational velocity
    omega=states(10:12); % uav angular velocity

    %%control inputs: the square of the propeller speeds 
    controls = SX.sym('controls', nu, 1);

    %%model params
    params = SX.sym('params', np, 1);
    m_v = params(1); %uav mass
    m_o = params(2); %payload mass
    k_f = params(3:8); %coeff. thrust for each propeller
    k_t = params(9:14); %coeff. drag for each propeller
    lp = params(15);  %coeff. uav arm length (assumed the same for all props)
    alpha = params(16:21); %prop tilt angle for each propeller
    MoI = params(22:24); %uav moment of inertia
    rc  = params(25:27); %uav+object CoM offset
    W_ext = params(28:33);%external disturbances

    %params_u = [m_v;rc;k_f;k_t;alpha];
    params_u = [m_v;rc];
    np_u = size(params_u,1);
    
    params_c = SX.sym('params_c', np, 1);
    m_v_c = params_c(1); %uav mass
    m_o_c = params_c(2); %payload mass
    k_f_c = params_c(3:8); %coeff. thrust for each propeller
    k_t_c = params_c(9:14); %coeff. drag for each propeller
    lp_c = params_c(15);  %coeff. uav arm length (assumed the same for all props)
    alpha_c = params_c(16:21); %prop tilt angle for each propeller
    MoI_c = params_c(22:24); %uav moment of inertia
    rc_c  = params_c(25:27); %uav+object CoM offset
    W_ext_c = params_c(28:33);%external disturbances

    %% %%%%%%%%%%%%%%% Model Computations %%%%%%%%%%%%%%%%%%%%

    %%equations of motion
    m_sys = m_v+m_o;
    R_v = Rz(rpy(3))*Ry(rpy(2))*Rx(rpy(1));
    g = 9.81;
    G_v = WrenchMapGen(k_t,k_f,alpha,0,lp);
    R_G_v = [R_v zeros(3);zeros(3) eye(3)];
    I_v = diag(MoI);%3x3 diag. uav Inertia mat.
    Inertia_mat  = [m_sys*eye(3) -m_sys*skewMat(rc);...
                    m_sys*skewMat(rc) I_v-m_sys*skewMat(rc)*skewMat(rc)];
    %%sum of forces & torques
    f_tot = G_v(1:3,:)*controls - m_sys*g*R_v'*[0;0;1] - m_sys*skewMat(omega)*skewMat(omega)*rc;
    tau_tot = G_v(4:6,:)*controls - m_sys*g*skewMat(rc)*R_v'*[0;0;1] ... 
                -skewMat(omega)*(I_v - skewMat(rc)*skewMat(rc))*omega;
    %%forward dynamics
    b_acc_v = Inertia_mat\[f_tot;tau_tot];        
    acc_v = R_G_v*b_acc_v;
    rpy_dt =  rpyDerivative(R_v*omega, rpy);
    ff = [v;rpy_dt;acc_v];

    f = Function('f',{states,params,controls},{ff});

    %%output equations y=h(x,p)
    p_o = SX.sym('p_o',3,1); % obstacle position
    h = props_2_obst_dist(p_o,lp,p,R_v);
    y = Function('y',{states,params,p_o},{h});

    %% %%%%%%%%%%%%%%% Controller Computations %%%%%%%%%%%%%%%%%%%%
    ng = 18;     
    nref = 9;
    ncsi =  6;

    %%controller states
    csi = SX.sym('csi',ncsi,1);

    %%controller reference signals
    p_des = SX.sym('p_des',3,1);
    v_des = SX.sym('v_des',3,1);
    a_des = SX.sym('a_des',3,1);
    rpy_des = SX.sym('rpy_des',3,1); %desired orientation parameterized using a roll-pitch-yaw representation
    rpy_dt_des = SX.sym('rpy_dt_des',3,1);
    rpy_ddt_des = SX.sym('rpy_ddt_des',3,1);
    refs = [p_des;v_des;a_des;rpy_des;rpy_dt_des;rpy_ddt_des];

    %%Converting rpy references to Rotation matrix and angular velocity 
    % references
    R_des = Rz(rpy_des(3))*Ry(rpy_des(2))*Rx(rpy_des(1));
    T_ref = [[cos(rpy_des(2))*cos(rpy_des(3)), -sin(rpy_des(3)), 0];
     [cos(rpy_des(2))*sin(rpy_des(3)), cos(rpy_des(3)), 0]
     [-sin(rpy_des(2)), 0, 1]];

    rvx = rpy_dt_des(1);
    rvy = rpy_dt_des(2);
    rvz = rpy_dt_des(3);

    Tdot_ref = [[-rvy*sin(rpy_des(2))*cos(rpy_des(3))- rvz*cos(rpy_des(2))*sin(rpy_des(3)), -rvz*cos(rpy_des(3)), 0];
     [-rvy*sin(rpy_des(2))*sin(rpy_des(3)) + rvz*cos(rpy_des(2))*cos(rpy_des(3)), -rvz*sin(rpy_des(3)), 0]
     [-rvy*cos(rpy_des(2)), 0, 0]];
    omega_des = R_des'*(T_ref*rpy_dt_des);
    omega_dt_des = R_des'*(T_ref*rpy_ddt_des + Tdot_ref*rpy_dt_des) ;

    %%Controller gains
    gains = SX.sym('gains',ng,1);
    Kp = diag(gains(1:3));
    Kv = diag(gains(4:6));
    Kp_i = diag(gains(7:9));
    KR = diag(gains(10:12));
    Kw = diag(gains(13:15));
    Kr_i = diag(gains(16:18));

    %%Controller equations
    m_sys_c = m_v_c + m_o_c;
    R_v = Rz(rpy(3))*Ry(rpy(2))*Rx(rpy(1));
    g = 9.81;
    G_v_c = WrenchMapGen(k_t_c,k_f_c,alpha_c,0,lp_c);
    I_v_c = diag(MoI_c);%3x3 diag. uav Inertia mat.
    Inertia_mat_c  = [m_sys_c*eye(3) -m_sys_c*skewMat(rc_c);...
                    m_sys_c*skewMat(rc_c) I_v_c-m_sys_c*skewMat(rc_c)*skewMat(rc_c)];
    u_virt1 = a_des + Kp*(p_des - p) + Kv*(v_des - v) + Kp_i*csi(1:3);
    er = vmap(R_des, R_v);
    u_virt2 =   KR*er + Kw*(omega_des-omega) + Kr_i*csi(4:6);
    u_virt = [u_virt1;u_virt2];
    b_R_G_v = [R_v' zeros(3);zeros(3) eye(3)];
    b_u_virt_v = b_R_G_v*u_virt;
    f_bias = - m_sys_c*g*R_v'*[0;0;1] - m_sys_c*skewMat(omega)*skewMat(omega)*rc_c;
    tau_bias = - m_sys_c*g*skewMat(rc_c)*R_v'*[0;0;1] ... 
                -skewMat(omega)*(I_v_c - skewMat(rc_c)*skewMat(rc_c))*omega;
    u_ctrl = G_v_c\(Inertia_mat_c*b_u_virt_v - [f_bias;tau_bias]);        
    g_csi = [(p_des - p);-omega+0.8*er];

    f_csi = Function('f_csi',{states,csi,refs,params_c},{g_csi});
    u = Function('u',{states,csi,refs,params_c,gains},{u_ctrl});
    
    %% %%%%%%%%%%%%%%% Sensitivity Computations %%%%%%%%%%%%%%%%%%%%

    dfdq = jacobian(ff,states);
    dfdu = jacobian(ff,controls);
    dfdp = jacobian(ff,params_u);
    dudq = jacobian(u_ctrl,states);
    dfdq_n = dfdq+dfdu*dudq;
    dgdq = jacobian(g_csi,states);
    dgdcsi = jacobian(g_csi,csi);
    dudcsi = jacobian(u_ctrl,csi);
    dydq = jacobian(h,states);
    dydp = jacobian(h,params_u);


    PI = SX.sym('PI',nx,np_u);
    PI_csi = SX.sym('PI_csi',ncsi,np_u);

    PSI = SX.sym('PSI',nx,nx);
    PSI_csi = SX.sym('PSI_csi',ncsi,nx);

    PIdot = dfdq_n*PI + dfdu*dudcsi*PI_csi + dfdp;
    PIdot_csi = dgdq*PI + dgdcsi*PI_csi;
    Theta =  dudq*PI + dudcsi*PI_csi;
    PI_y = dydq*PI + dydp;

    PSIdot = dfdq_n*PSI + dfdu*dudcsi*PSI_csi;
    PSIdot_csi = dgdq*PSI + dgdcsi*PSI_csi;
    Phi = dudq*PSI + dudcsi*PSI_csi;
    PSI_y = dydq*PSI;

    %% Creating and saving relevant functions to MATLAB workspace
    PI_dt = Function('PI_dt',{states,csi,PI,PI_csi,refs,params,params_c,gains,controls},{PIdot});
    PI_dt_csi = Function('PI_dt_csi',{states,csi,PI,PI_csi,refs,params,params_c,gains,controls},{PIdot_csi});
    PSI_dt = Function('PSI_dt',{states,csi,PSI,PSI_csi,refs,params,params_c,gains,controls},{PSIdot});
    PSI_dt_csi = Function('PSI_dt_csi',{states,csi,PSI,PSI_csi,refs,params,params_c,gains,controls},{PSIdot_csi});
    THETA = Function('THETA',{states,csi,PI,PI_csi,refs,params,params_c,gains,controls},{Theta});
    PHI = Function('PHI',{states,csi,PSI,PSI_csi,refs,params,params_c,gains,controls},{Phi});
    PIY = Function('PIY',{states,params,params_c,p_o,PI},{PI_y});
    PSIY = Function('PSIY',{states,params,params_c,p_o,PSI},{PSI_y});

    %% %%%%%%%%%%%%%%% Robot data structure %%%%%%%%%%%%%%%%%%%%
    robot.dynamics = f;
    robot.output = y;
    robot.controller_dynamics = f_csi;
    robot.controller =  u;
    robot.dim.nx = nx;
    robot.dim.ncsi = ncsi;
    robot.dim.nu = nu;
    robot.dim.ng = ng;
    robot.dim.np = np;
    robot.dim.np_u = np_u;
    robot.dim.nx_u = 3;


    robot.PI_dynamics = PI_dt;
    robot.PI_csi_dynamics = PI_dt_csi;
    robot.Theta = THETA;
    robot.PI_y_dynamics = PIY;
    robot.PSI_dynamics = PSI_dt;
    robot.PSI_csi_dynamics = PSI_dt_csi;
    robot.Phi = PHI;  
    robot.PSI_y_dynamics = PSIY;


end