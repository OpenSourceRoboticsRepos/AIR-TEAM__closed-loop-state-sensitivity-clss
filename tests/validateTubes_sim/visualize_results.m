%% Plot File: 

%% load data
N_runs = 100;

%load('data/tube_validation_exp/estimated_sens_data_nu_ellipsoid_PID.mat');
%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID.mat');

%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID_unscaled.mat');


%% visualization parameters 
tube_linewidth = 2.5;
data_linewidth = 0.2;

x_upper = full(x_upper);
x_upper(:,1) = x_upper(:,2); 

x_lower = full(x_lower);
x_lower(:,1) = x_lower(:,2); 

%% plot x_data, y_data, z_data
data = ValidateFrameworkScenario(pi,pf);

time_q = 0:data.dt:data.T;
axisfont = 18;

figure
subplot(2,3,1)
hold on 
plot(time_q,X_runs(1,:,1),'LineWidth',data_linewidth)
plot(time_q,full(x_upper(1,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_q,full(x_lower(1,:)),'--','Color', 'r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,2)
hold on
plot(time_q,X_runs(2,:,1),'LineWidth',data_linewidth)
plot(time_q,full(x_upper(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(2,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,3)
hold on
plot(time_q,X_runs(3,:,1),'LineWidth',data_linewidth)
plot(time_q,full(x_upper(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(3,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,4)
hold on 
for i=1:N_runs
    hold on
    plot(time_q,X_runs(1,:,i),'LineWidth',data_linewidth)

end
plot(time_q,full(x_upper(1,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_q,full(x_lower(1,:)),'--','Color', 'r','LineWidth',tube_linewidth)
grid on 
xlabel('time (sec)',fontsize=axisfont) 
ylabel('pos (m)',fontsize=axisfont) 
hold off




subplot(2,3,5)
hold on
for i=1:N_runs
    hold on
    plot(time_q,X_runs(2,:,i),'LineWidth',data_linewidth)
end
plot(time_q,full(x_upper(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(2,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off
 


subplot(2,3,6)
hold on 
for i=1:N_runs
    hold on
%    plot(time_q,X_runs(3,:,i),'Color','b','LineWidth',data_linewidth)
    plot(time_q,X_runs(3,:,i),'LineWidth',data_linewidth)

end
plot(time_q,full(x_upper(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(3,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%ylabel('pos (m)',fontsize=axisfont) 
xlabel('time (sec)',fontsize=axisfont) 
hold off


%% roll-pitch-yaw
figure
subplot(2,3,1)
hold on 
plot(time_q,rad2deg(X_runs(4,:,1)),'LineWidth',data_linewidth)
plot(time_q,rad2deg(full(x_upper(4,:))),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(4,:))),'--','Color', 'r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('angle (deg)',fontsize=axisfont) 
hold off

subplot(2,3,2)
hold on
plot(time_q,rad2deg(X_runs(5,:,1)),'LineWidth',data_linewidth)
plot(time_q,rad2deg(full(x_upper(5,:))),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(5,:))),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('angle (deg)',fontsize=axisfont) 
hold off

subplot(2,3,3)
hold on
plot(time_q,rad2deg(X_runs(6,:,1)),'LineWidth',data_linewidth)
plot(time_q,rad2deg(full(x_upper(6,:))),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(6,:))),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('angle (deg)',fontsize=axisfont) 
hold off

subplot(2,3,4)
hold on 
for i=1:N_runs
    hold on
    plot(time_q,rad2deg(X_runs(4,:,i)),'LineWidth',data_linewidth)

end
plot(time_q,rad2deg(full(x_upper(4,:))),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(4,:))),'--','Color', 'r','LineWidth',tube_linewidth)
grid on 
xlabel('time (sec)',fontsize=axisfont) 
ylabel('angle (deg)',fontsize=axisfont) 
hold off




subplot(2,3,5)
hold on
for i=1:N_runs
    hold on
    plot(time_q,rad2deg(X_runs(5,:,i)),'LineWidth',data_linewidth)
end
plot(time_q,rad2deg(full(x_upper(5,:))),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(5,:))),'--','Color','r','LineWidth',tube_linewidth)
grid on 
xlabel('time (sec)',fontsize=axisfont) 
%ylabel('angle (deg)',fontsize=axisfont) 
hold off
 


subplot(2,3,6)
hold on 
for i=1:N_runs
    hold on
%    plot(time_q,X_runs(3,:,i),'Color','b','LineWidth',data_linewidth)
    plot(time_q,rad2deg(X_runs(6,:,i)),'LineWidth',data_linewidth)

end
plot(time_q,rad2deg(full(x_upper(6,:))),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,rad2deg(full(x_lower(6,:))),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%ylabel('angle (deg)',fontsize=axisfont) 
xlabel('time (sec)',fontsize=axisfont) 
hold off


