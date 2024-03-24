function y_f = props_2_obst_dist(x_obs,lprop,x,R_b)

            b_xpr_1 = [lprop;0;0];
            b_xpr_2 = Rz(pi/3)*[lprop;0;0];
            b_xpr_3 = Rz(2*pi/3)*[lprop;0;0];
            b_xpr_4 = Rz(3*pi/3)*[lprop;0;0];
            b_xpr_5 = Rz(4*pi/3)*[lprop;0;0];
            b_xpr_6 = Rz(5*pi/3)*[lprop;0;0];
            
            
            xpr1 = x + R_b*b_xpr_1;
            xpr2 = x + R_b*b_xpr_2;
            xpr3 = x + R_b*b_xpr_3;
            xpr4 = x + R_b*b_xpr_4;
            xpr5 = x + R_b*b_xpr_5;
            xpr6 = x + R_b*b_xpr_6;
            
            y_f = [norm(xpr1-x_obs);...
                 norm(xpr2-x_obs);...
                 norm(xpr3-x_obs);...
                 norm(xpr4-x_obs);...
                 norm(xpr5-x_obs);...
                 norm(xpr6-x_obs)];

end