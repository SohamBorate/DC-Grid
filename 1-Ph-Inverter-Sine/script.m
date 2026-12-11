%% constants

f = 50; % output frequency
vdc = 325; % supply voltage
p = 250000; % output power
modulation_index = 0.9;
frequency_ratio = 100;
vrms = (vdc - 1.6) / sqrt(2); % output voltage

i = p / vrms;
w = 2 * pi * f; % output frequency

%% carrier

cf = f * frequency_ratio; % carrier frequency
ct = 1 / cf; % carrier period
carrier_v = (vdc - 1.6) * modulation_index;
carrier_t = [0 ct / 2 ct];
carrier_a = [-carrier_v carrier_v -carrier_v];

%% LC low pass filter

filter_f = f + 10;
filter_l = vrms / (2 * pi * filter_f * i);

% filter_l = 8.895e-3;
filter_c = 1 / ((2 * pi * filter_f)^2 * filter_l);
% filter_c = 343.7e-6;
