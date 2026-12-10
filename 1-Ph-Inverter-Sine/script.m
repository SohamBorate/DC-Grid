%% constants

f = 50; % output frequency
vdc = 9; % output frequency

modulation_index = 0.9;
frequency_ratio = 100;

w = 2 * pi * f; % output frequency

%% carrier

cf = f * frequency_ratio; % carrier frequency
ct = 1 / cf; % carrier period
carrier_v = vdc * modulation_index;
carrier_t = [0 ct / 2 ct];
carrier_a = [-carrier_v carrier_v -carrier_v];

%% filter

