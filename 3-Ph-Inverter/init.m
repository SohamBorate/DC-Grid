% automatically sets the simulation time and step time based on frequency

T_period = 1 / f;
% dt = T_period / 20000;
dt = 1 / (200 * cf);
% dt = 1e-6;
T_stop = 2 * T_period;
% T_stop = 100e-3;