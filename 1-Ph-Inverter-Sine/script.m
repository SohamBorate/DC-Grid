%% constants

f = 50; % output frequency
w = 2 * pi * f;
vdc = 400 - 1.6; % supply voltage
p = 6.6e3; % output power
vout = 110; % RMS
frequency_ratio = 1000;

voutm = vout * sqrt(2);
modulation_index = (vout * sqrt(2)) / vdc;

iout = p / vout;
di = 10;

%% carrier

cf = f * frequency_ratio; % carrier frequency
ct = 1 / cf; % carrier period
carrier_v = voutm / modulation_index;
carrier_t = [0 ct / 2 ct];
carrier_a = [-carrier_v carrier_v -carrier_v];

%% LC low pass filter

filter_f = 1e3;

filter_l = vdc / (2 * cf * di);

filter_c = 1 / ((2 * pi * filter_f)^2 * filter_l);

%% Error Controller

pid_p = 0;
pid_i = 0;
pid_d = 0;

G = tf(1, [filter_l*filter_c, filter_l/(vout^2/p), 1]);          % PWM gain is 1 because carrier_v = vdc
C_pi = pidtune(G, 'PI', 2*pi*150); % crossover well below the 1 kHz LC resonance

