%% Initial valve area computation for steady start
% Known parameters (adjust if different in your model)

Cd = 0.8;              % discharge coefficient of valve
rho = 1.2;             % air density [kg/m^3]
mdot_in = 0.4;         % pack mass flow rate into cabin [kg/s]
Pcabin0 = 101325;      % initial cabin pressure [Pa]
Pout0 = 101325;        % ambient (outside) pressure [Pa]

% small epsilon to prevent division by zero when Pcabin0 ≈ Pout0
eps = 1.0;

%% Compute required valve area (A_init)
% mdot_out = Cd * Av * sqrt(2 * rho * (Pcabin - Pout))
% => Av = mdot_out / (Cd * sqrt(2 * rho * ΔP))
% At steady start, mdot_out ≈ mdot_in, ΔP ≈ Pcabin0 - Pout0

dP = max(Pcabin0 - Pout0, eps);
A_init = mdot_in / (Cd * sqrt(2 * rho * dP));

%% Display and store result
fprintf('Initial valve area A_init = %.6f m^2\n', A_init);

% Optional: send it to base workspace for Simulink use
assignin('base', 'A_init', A_init);
