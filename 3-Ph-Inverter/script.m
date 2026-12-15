%% constants

f = 50; % output frequency
w = 2 * pi * f;
vdc = 400 - 1.6; % supply voltage
p = 6.6e3; % output power
vout = 240; % RMS
frequency_ratio = 10;

voutm = vout * sqrt(2);
modulation_index = 2 * (vout * sqrt(2)) / vdc;

iout = p / vout;
di = 1;

r_phase = 0;
y_phase = -2 * pi / 3;
b_phase = -4 * pi / 3;

vref = voutm;

%% SPWM

cf = f * frequency_ratio; % carrier frequency
ct = 1 / cf; % carrier period
carrier_v = (vref) / modulation_index;
carrier_t = [0 ct / 2 ct];
carrier_a = [-carrier_v carrier_v -carrier_v];

%% LC low pass filter

filter_f = 1e3;

filter_l = 1e-12; % vdc / (2 * cf * di);

filter_c = 1e-12; % 1 / ((2 * pi * filter_f)^2 * filter_l);

%% Error Controller

pid_p = 0; % 10
pid_i = 0; % 1
pid_d = 0; % 1
