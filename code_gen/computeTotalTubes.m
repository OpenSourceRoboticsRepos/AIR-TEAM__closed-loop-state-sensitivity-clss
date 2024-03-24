function bounds =  computeTotalTubes(MATPI,MATPSI,WPI,WPSI,rows,cols_PI,cols_PSI)
  
    xfirstIdx = rows(1);
    xlastIdx = rows(2);
    
    pifirstIdx = cols_PI(1);
    pilastIdx = cols_PI(2);

    psifirstIdx = cols_PSI(1);
    psilastIdx = cols_PSI(2);


    bounds = [];
    
    for i=xfirstIdx:xlastIdx
        PI_i = MATPI(i,pifirstIdx:pilastIdx);
        PSI_i = MATPSI(i,psifirstIdx:psilastIdx);

        PI_tot = [PI_i PSI_i];
        W_tot = blkdiag(WPI,WPSI); 

        J=PI_tot*W_tot*PI_tot';
        bounds = [bounds;sqrt(J)];

    end

end