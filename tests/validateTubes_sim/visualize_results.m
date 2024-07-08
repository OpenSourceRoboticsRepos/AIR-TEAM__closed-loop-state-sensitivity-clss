%% Plot File: 

%% load data
%N_runs = 500;

%load('data/tube_validation_exp/estimated_sens_data_nu_ellipsoid_PID.mat');
%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID.mat');

%load('data/tube_validation_exp/sim_tube_results_large_dataset_nu_ellipsoid_PID_unscaled.mat');

ORIENTATION_PLOTS = 0;
REFORMATED_PLOTS = 0;

%% visualization parameters 
tube_linewidth = 2.5;
data_linewidth = 0.2;

x_upper = full(x_upper);
x_upper(:,1) = x_upper(:,2); 

x_lower = full(x_lower);
x_lower(:,1) = x_lower(:,2); 

u_upper = full(u_upper);
u_lower = full(u_lower);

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
if ORIENTATION_PLOTS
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

end

%% plot control inputs first 3
time_u = time_q(:,1:end-1);

figure
subplot(2,3,1)
hold on 
plot(time_u,U_runs(1,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(1,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_u,full(u_lower(1,:)),'--','Color', 'r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('(Hz^2)',fontsize=axisfont) 
hold off

subplot(2,3,2)
hold on
plot(time_u,U_runs(2,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,3)
hold on
plot(time_u,U_runs(3,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,4)
hold on 
for i=1:N_runs
    hold on
    plot(time_u,U_runs(1,:,i),'LineWidth',data_linewidth)

end
plot(time_u,full(u_upper(1,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_u,full(u_lower(1,:)),'--','Color', 'r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
xlabel('time (sec)',fontsize=axisfont) 
ylabel('(Hz^2)',fontsize=axisfont) 
hold off




subplot(2,3,5)
hold on
for i=1:N_runs
    hold on
    plot(time_u,U_runs(2,:,i),'LineWidth',data_linewidth)
end
plot(time_u,full(u_upper(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off
 


subplot(2,3,6)
hold on 
for i=1:N_runs
    hold on
%    plot(time_u,X_runs(3,:,i),'Color','b','LineWidth',data_linewidth)
    plot(time_u,U_runs(3,:,i),'LineWidth',data_linewidth)

end
plot(time_u,full(u_upper(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%ylabel('pos (m)',fontsize=axisfont) 
xlabel('time (sec)',fontsize=axisfont) 
hold off

%% plot control inputs second 3
figure
subplot(2,3,1)
hold on 
plot(time_u,U_runs(4,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(4,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_u,full(u_lower(4,:)),'--','Color', 'r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('(Hz^2)',fontsize=axisfont) 
hold off

subplot(2,3,2)
hold on
plot(time_u,U_runs(5,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,3)
hold on
plot(time_u,U_runs(5,:,1),'LineWidth',data_linewidth)
plot(time_u,full(u_upper(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
%xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off

subplot(2,3,4)
hold on 
for i=1:N_runs
    hold on
    plot(time_u,U_runs(4,:,i),'LineWidth',data_linewidth)

end
plot(time_u,full(u_upper(4,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_u,full(u_lower(4,:)),'--','Color', 'r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
xlabel('time (sec)',fontsize=axisfont) 
ylabel('(Hz^2)',fontsize=axisfont) 
hold off




subplot(2,3,5)
hold on
for i=1:N_runs
    hold on
    plot(time_u,U_runs(5,:,i),'LineWidth',data_linewidth)
end
plot(time_u,full(u_upper(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(5,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)

grid on 
xlabel('time (sec)',fontsize=axisfont) 
%ylabel('pos (m)',fontsize=axisfont) 
hold off
 


subplot(2,3,6)
hold on 
for i=1:N_runs
    hold on
%    plot(time_u,X_runs(3,:,i),'Color','b','LineWidth',data_linewidth)
    plot(time_u,U_runs(6,:,i),'LineWidth',data_linewidth)

end
plot(time_u,full(u_upper(6,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,full(u_lower(6,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*100^2,'--','Color','b' ,'LineWidth',tube_linewidth)
plot(time_u,ones(1,300)*16^2,'--','Color','b' ,'LineWidth',tube_linewidth)
grid on 
%ylabel('pos (m)',fontsize=axisfont) 
xlabel('time (sec)',fontsize=axisfont) 
hold off

%%

if REFORMATED_PLOTS

figure

subplot(1,3,1)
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




subplot(1,3,2)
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
 


subplot(1,3,3)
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

end

%%

if REFORMATED_PLOTS

time_q = 0:0.01:3;
axisfont = 18;
data_linewidth = 0.05;

figure
subplot(3,1,1)
hold on 
for i=1:N_runs
    hold on
    %plot(time_q,X_runs(1,:,i),'LineWidth',data_linewidth,'color',[0.5 0.5 0.5])
    plot(time_q,X_runs(1,:,i),'LineWidth',data_linewidth)

end
plot(time_q,full(x_upper(1,:)),'--','Color','r' ,'LineWidth',tube_linewidth)
plot(time_q,full(x_lower(1,:)),'--','Color', 'r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('[m]',fontsize=axisfont) 
hold off




subplot(3,1,2)
hold on
for i=1:N_runs
    hold on
%    plot(time_q,X_runs(2,:,i),'LineWidth',data_linewidth,'color',[0.5 0.5 0.5])
    plot(time_q,X_runs(2,:,i),'LineWidth',data_linewidth)

end
plot(time_q,full(x_upper(2,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(2,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
%xlabel('time (sec)',fontsize=axisfont) 
ylabel('[m]',fontsize=axisfont) 
hold off

 


subplot(3,1,3)
hold on 
for i=1:N_runs
    hold on
    plot(time_q,X_runs(3,:,i),'LineWidth',data_linewidth)
%    plot(time_q,X_runs(3,:,i),'LineWidth',data_linewidth,'color',[0.5 0.5 0.5])

end
plot(time_q,full(x_upper(3,:)),'--','Color','r','LineWidth',tube_linewidth)
plot(time_q,full(x_lower(3,:)),'--','Color','r','LineWidth',tube_linewidth)
grid on 
ylabel('[m]',fontsize=axisfont) 
xlabel('[s]',fontsize=axisfont) 
hold off

end