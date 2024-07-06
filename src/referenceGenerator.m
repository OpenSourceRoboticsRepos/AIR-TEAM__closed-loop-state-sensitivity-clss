function refs = referenceGenerator(p_i,p_f,t,TF,a)
    import casadi.*

    %load trajectory function
    OriTraj = Function.load('/home/amr/workspace/AIR-TEAM/closed-loop-state-sensitivity-clss/code_gen/OriTraj.casadi');
    R = Function.load('/home/amr/workspace/AIR-TEAM/closed-loop-state-sensitivity-clss/code_gen/R.casadi');


    %
    ax = a(:,1);
    ay = a(:,2);
    az = a(:,3);
    ar = a(:,4);
    ap = a(:,5);
    ayaw = a(:,6);
    
    %%computing reference signals
   tau_curr = if_else(t>=TF,1,t/TF);
%    if t>=TF
%        tau_curr = 1;
%    else
%        tau_curr = t/TF;
%    end
   %tau_curr = t/TF;

   ref_x = R('in_p',p_i(1),'out_p',p_f(1),'coeff',ax,'norm_time',tau_curr,'TT',TF);
   ref_y = R('in_p',p_i(2),'out_p',p_f(2),'coeff',ay,'norm_time',tau_curr,'TT',TF);
   ref_z = R('in_p',p_i(3),'out_p',p_f(3),'coeff',az,'norm_time',tau_curr,'TT',TF);
   ref_roll = OriTraj('coeff',ar,'norm_time',tau_curr,'TT',TF);
   ref_pitch = OriTraj('coeff',ap,'norm_time',tau_curr,'TT',TF);
   ref_yaw = OriTraj('coeff',ayaw,'norm_time',tau_curr,'TT',TF);
   pdes = [ref_x.pr;ref_y.pr;ref_z.pr];
   vdes = [ref_x.vr;ref_y.vr;ref_z.vr];
   ades = [ref_x.ar;ref_y.ar;ref_z.ar];
   rpy_refs = [ref_roll.pr;ref_pitch.pr;ref_yaw.pr];
   rpy_vrefs = [ref_roll.vr;ref_pitch.vr;ref_yaw.vr];
   rpy_arefs = [ref_roll.ar;ref_pitch.ar;ref_yaw.ar];
   refs = [pdes;vdes;ades;rpy_refs;rpy_vrefs;rpy_arefs];

end