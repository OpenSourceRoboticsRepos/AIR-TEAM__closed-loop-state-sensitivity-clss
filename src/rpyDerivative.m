function rpy_dt = rpyDerivative(omega,rpy)

    theta_x = rpy(1);
    theta_y = rpy(2);
    theta_z = rpy(3);
    
    T = [[cos(theta_y)*cos(theta_z), -sin(theta_z), 0];
     [cos(theta_y)*sin(theta_z), cos(theta_z), 0]
     [-sin(theta_y), 0, 1]]; 
     
    rpy_dt = T\(omega);
end