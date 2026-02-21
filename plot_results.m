%% Run parameter file
run('Const_Dyanmic_Trac_Effort_simulink.m')

%% Run Simulink model
simOut = sim('Const_variable_trac_effort.slx');   % Replace with your model name

%% Extract Data
velocity = simOut.Velocity.Data;
torque   = simOut.Motor_Torque.Data;
power    = simOut.Motor_Power.Data;

%% Convert power to kW
power_kW = power / 1000;

%% Plot Torque & Power vs Velocity
figure

yyaxis left
plot(velocity, torque, 'LineWidth', 2)
ylabel('Motor Torque (Nm)')

yyaxis right
plot(velocity, power_kW, 'LineWidth', 2)
ylabel('Power (kW)')

xlabel('Vehicle Velocity (kmph)')
title('Motor Torque & Power vs Vehicle Velocity')
grid on
legend('Torque','Power')

%% Save as PNG
saveas(gcf, 'Torque_Power_vs_Velocity.png')
