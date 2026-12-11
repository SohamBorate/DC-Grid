% automatically sets the simulation time and step time based on frequency

T_period = 1 / f;
dt = T_period / 20000;
% dt = 1e-6;
T_stop = 12 * T_period;
% T_stop = 100e-3;