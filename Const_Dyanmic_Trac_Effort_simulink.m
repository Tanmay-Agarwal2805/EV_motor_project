%%% Dynamic Equation : Vaariable Fte%%%
%% Inputs %% 
G     = 8.19;          % Gear Ratio
r     = 0.315;         % Radius of wheel (m)
mu_rr = 0.01;        % Rolling Friction Coefficient
Cd    = 0.26;        % Drag Coeficient
Ar    = 2.2;         % Frontal Area
m     = 1645;        % Mass of vehicle (kg)
m1    = 0.05*m;      % Angular accln resiatance, assuption 5% mass [Jm*G*G*(1/eff_gear))]
eff_gear = 0.97;      % Gear efficiency
rho      = 1.25;     % Air density (kg/m^3)
Tmax     = 254;       % Max torque of electric motor (Nm)
theta    = 0;        % slope (degrees)
g        = 9.81;     % Gravity accln (m/s^2)
Prated   = 80000;      % Max output power of rotor motor (W)
kmphmax  = 150;       % Max speed (kmph)(41.6 m/s)
V_rated = ((Prated / Tmax)*r )/G ;    % rated velocity
disp ('Simulation Completed Successfully')