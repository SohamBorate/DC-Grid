%% Initials

f = 50; % output frequency
w = 2 * pi * f; % output frequency
v = 9; % output frequency

cf = f * 1e3; % carrier frequency
ct = 1 / cf; % carrier period
carrier_t = [0 ct / 4 ct / 2 3 * ct / 4 ct];

%% filter

