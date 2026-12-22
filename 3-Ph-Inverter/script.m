%% constants

f = 50; % output frequency
w = 2 * pi * f;
vdc = 400 - 1.6; % supply voltage
p = 6.6e3; % output power
vout = 110; % RMS, phase to neutral
frequency_ratio = 100;

voutm = vout * sqrt(2);

modulation_index = 2 * voutm / vdc;

iout = p / (3 * vout);
di = 0.2 * iout * sqrt(2); % current ripple

r_phase = 0;
y_phase = -2 * pi / 3;
b_phase = -4 * pi / 3;

vref = voutm;

%% SPWM

cf = f * frequency_ratio; % carrier frequency
ct = 1 / cf; % carrier period
carrier_v = (vref) / modulation_index;
carrier_t = [0 ct/2 ct];
carrier_a = [-carrier_v carrier_v -carrier_v];

%% LC low pass filter

filter_f = 3 * f;

filter_l = vdc / (2 * cf * di);

filter_c = 1 / ((2 * pi * filter_f)^2 * filter_l);

%% Error Controller

pid_p = 0; % 10
pid_i = 0; % 1
pid_d = 0; % 1

%% Load

load_r = 3 * (vout ^ 2) / p;
