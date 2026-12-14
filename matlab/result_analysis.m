%%
clc
VSS_COMMAND= 1
x=estim;
y=posref;
%% 

% x values-------------------------------------------
x_estimate=x.signals.values(:,1);
y_estimate=x.signals.values(:,2);
z_estimate=x.signals.values(:,3);

vx_estimate=x.signals.values(:,7);
vy_estimate=x.signals.values(:,8);
vz_estimate=x.signals.values(:,9);

% y values ------------------------------------------
x_reference=y.signals.values(:,1);
y_reference=y.signals.values(:,2);
z_reference=y.signals.values(:,3);

vx_reference=y.signals.values(:,4);
vy_reference=y.signals.values(:,5);
vz_reference=y.signals.values(:,6);

%%
figure(1)
subplot(3,1,1);
plot(x.time,x_estimate,y.time,x_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('p[m]')
legend('estimate','reference')
title('X')

subplot(3,1,2);
plot(y.time,y_estimate,y.time,y_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('p[m]')
legend('estimate','reference')
title('Y')

subplot(3,1,3);
plot(x.time,z_estimate,y.time,z_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('p[m]')
legend('estimate','reference')
title('Z')
%----------------------------------

figure (2)
subplot(3,1,1);
plot(x.time,vx_estimate,y.time,vx_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('v[m/s]')
legend('estimate','reference')
title('Vx')

subplot(3,1,2);
plot(x.time,vy_estimate,y.time,vy_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('v[m/s]')
legend('estimate','reference')
title('Vy')

subplot(3,1,3);
plot(x.time,vz_estimate,y.time,vz_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('v[m/s]')
legend('estimate','reference')
title('Vz')

%stepinfo(x,y)
%%
figure (3)
plot(x.time,vx_estimate,y.time,vx_reference)
ylim([-5 5])
xlabel('t[s]')
ylabel('v[m/s]')
legend('estimate','reference')
title('Vx')
%%
% figure(4)
% plot(x.time,x_estimate,x.time,x_reference)
% ylim([-5 5])
% xlabel('t[s]')
% ylabel('p[m]')
% legend('estimate','reference')
% title('X')

% figure(5)
% plot(y.time,y_estimate,y.time,y_reference)
% ylim([-5 5])
% xlabel('t[s]')
% ylabel('p[m]')
% legend('estimate','reference')
% title('Y')
