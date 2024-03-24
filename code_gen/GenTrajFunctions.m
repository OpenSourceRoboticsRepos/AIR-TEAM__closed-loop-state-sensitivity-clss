import casadi.*

%% Polynomial Parameterization
% 7th order polynomial

tau = SX.sym('tau');
T_traj = SX.sym('T_traj');
pin = SX.sym('pin');
pfin = SX.sym('pfin');
ncoef = 8;
a = SX.sym('a',ncoef,1);

p_ref = pin + (pfin - pin)*( a(1)*(tau^7) + a(2)*(tau^6) + a(3)*(tau^5) + ...
        a(4)*(tau^4) + a(5)*(tau^3) + a(6)*(tau^2) + ...
        a(7)*tau + a(8));

v_ref = ((pfin - pin)/T_traj)*(7*a(1)*(tau^6) + 6*a(2)*(tau^5) + 5*a(3)*(tau^4) + ...
        4*a(4)*(tau^3) + 3*a(5)*(tau^2) + 2*a(6)*tau + ...
        a(7));

a_ref = ((pfin - pin)/(T_traj^2))*(42*a(1)*(tau^5) + 30*a(2)*(tau^4) + 20*a(3)*(tau^3) + ...
        12*a(4)*(tau^2) + 6*a(5)*tau + 2*a(6));

R = Function('R',{pin,pfin,a,tau,T_traj},{p_ref,v_ref,a_ref},{'in_p','out_p','coeff','norm_time','TT'}, {'pr', 'vr','ar'});


%% Polynomial Parameterization
% 7th order polynomial
a_th = SX.sym('a_th',ncoef,1);

th_ref = ( a_th(1)*(tau^7) + a_th(2)*(tau^6) + a_th(3)*(tau^5) + ...
        a_th(4)*(tau^4) + a_th(5)*(tau^3) + a_th(6)*(tau^2) + ...
        a_th(7)*tau + a_th(8));

th_v_ref = (1/T_traj)*(7*a_th(1)*(tau^6) + 6*a_th(2)*(tau^5) + 5*a_th(3)*(tau^4) + ...
        4*a_th(4)*(tau^3) + 3*a_th(5)*(tau^2) + 2*a_th(6)*tau + ...
        a_th(7));

th_a_ref = (1/(T_traj^2))*(42*a_th(1)*(tau^5) + 30*a_th(2)*(tau^4) + 20*a_th(3)*(tau^3) + ...
        12*a_th(4)*(tau^2) + 6*a_th(5)*tau + 2*a_th(6));

OriTraj = Function('OriTraj',{a_th,tau,T_traj},{th_ref,th_v_ref,th_a_ref},{'coeff','norm_time','TT'}, {'pr', 'vr','ar'});

R.save('R.casadi')
OriTraj.save('OriTraj.casadi')