%% script_wallTimeForFAVARofRegularlySampledData.m
%  This script calculates wall time to calculate AVAR of regularly sampled 
%  data for 2021_MECC
%
% This script was written on 2021_03_30 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Compare AVAR of regularly sampled data using Classical and FAVAR algorithms
rng('default') % Intialization

% Define constants and parameters
power_spectral_density  = 0.05; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

time_vector_store = NaN(2,17);
for i = 2:5
number_of_time_steps = (2^i)+1;

% Noise generation: Random Walk added to White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
               sampling_frequency, number_of_time_steps); % generate random walk
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
               sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk + white_noise;

% Data trimming and calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(1:(2^p + 1));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% Allan variance: Fast
tic
fcn_AVAR_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance
elapsed_time = toc;
time_vector_store(1,i-1) = elapsed_time;

% Allan variance: Classical
tic
fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance
elapsed_time = toc;
time_vector_store(2,i-1) = elapsed_time;
end

figure(01)
clf
plot((2.^(2:18)+1), time_vector_store(2,:)./time_vector_store(1,:), 'b', 'LineWidth', 1.2)
hold on
yline(1, 'k', 'LineWidth', 1.2);
grid on
set(gca, 'XScale', 'log')
set(gca, 'YScale', 'log')
ylabel('Ratio of wall time', 'Interpreter', 'Latex', 'FontSize', 13)
xlabel('Data length', 'Interpreter', 'Latex', 'FontSize', 13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Compare AVAR of irregularly sampled data using Classical and FAVAR algorithms
rng('default') % Intialization
power_spectral_density  = 0.05; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
upsampling_factor       = 25;

time_vector_store = NaN(3,16);
for j = 2:17
number_of_time_steps = (2^j)+1;

% Noise generation: Random Walk added to white noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

ireg_time_vector = NaN;
% generate noise signal
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_random_walk = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
noise_signal = ireg_white_noise+ireg_random_walk;

% Data trimming and calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation times

tic
% convert irregularly sampled data into weighted regularly sampled data
min_time = 0;
max_time = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
    ireg_time_vector, 1/sampling_frequency, min_time, max_time);
elapsed_time = toc;
time_vector_store(3,j-1) = elapsed_time;

% Allan variance: Compare FAVAR and Normal algorithm
tic
favar = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
elapsed_time = toc;
time_vector_store(1,j-1) = elapsed_time;

tic
avar  = fcn_AVAR_avarI(noise_signal, ireg_time_vector, list_of_correlation_time, ...
        sampling_interval, min_time, max_time);
elapsed_time = toc;
time_vector_store(2,j-1) = elapsed_time;

end

figure(02)
clf
plot((2.^(2:17)+1), time_vector_store(2,:)./time_vector_store(1,:), 'b', 'LineWidth', 1.2)
hold on
plot((2.^(2:17)+1), time_vector_store(2,:)./(time_vector_store(1,:)+time_vector_store(3,:)), 'r', 'LineWidth', 1.2)
yline(1, 'k', 'LineWidth', 1.2);
grid on
set(gca, 'XScale', 'log')
set(gca, 'YScale', 'log')
xlabel('Data size, $N$', 'Interpreter', 'Latex', 'FontSize', 13)
ylabel('Ratio of wall time', 'Interpreter', 'Latex', 'FontSize', 13)
legend('Without pre-processing', 'With pre-processing', 'Interpreter', 'Latex', 'FontSize', 13, 'Location', 'best')
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% DFAVAR and DFAVAR-I
% Define constants and parameters
rng('default') % Intialization
power_spectral_density  = 0.05; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

time_vector_store = NaN(2,17);
for j = 2:18
horizon_size         = (2^j)+1;
number_of_time_steps = horizon_size+1000;

% Noise generation: Random Walk added to White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
               sampling_frequency, number_of_time_steps); % generate random walk
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
               sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk + white_noise;

% Data trimming and calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% Dynamic Allan variance: DFAVAR
vector_recursive_elapsed_time = zeros(number_of_time_steps-horizon_size, 1);
for i = horizon_size:number_of_time_steps
    tic
    if i == horizon_size
        clear fcn_AVAR_dFavar
        data = noise_signal(1:horizon_size);
    else
        data = noise_signal(i-horizon_size:i);
    end
    recursive_davar = fcn_AVAR_dFavar(data, list_of_correlation_intervals); % calculate allan variance
    elapsed_time = toc;
    if i ~= horizon_size
        vector_recursive_elapsed_time(i-horizon_size) = elapsed_time;
    end
end

% Dynamic Allan variance: FAVAR
vector_brute_force_elapsed_time = zeros(number_of_time_steps-horizon_size, 1);
for i = horizon_size:number_of_time_steps
    tic
    data = noise_signal(i-horizon_size+1:i);
    brute_force_davar = fcn_AVAR_favar(data, list_of_correlation_intervals); % calculate allan variance
    elapsed_time = toc;
    if i ~= horizon_size
        vector_brute_force_elapsed_time(i-horizon_size) = elapsed_time;
    end
end

time_vector_store(1,j-1) = mean(vector_recursive_elapsed_time);
time_vector_store(2,j-1) = mean(vector_brute_force_elapsed_time);
end

figure(03)
subplot(2,1,1)
clf
plot((2.^(2:18)+1), time_vector_store(2,:)./time_vector_store(1,:), 'b', 'LineWidth', 1.2)
grid on
set(gca, 'XScale', 'log')
set(gca, 'YScale', 'log')
% xlabel('Horizon size, $N$', 'Interpreter', 'Latex', 'FontSize', 13)
ylabel('Ratio of wall time', 'Interpreter', 'Latex', 'FontSize', 13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% DFAVAR-I
% Define constants and parameters
rng('default') % Intialization
power_spectral_density  = 0.05; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

time_vector_store = NaN(2,17);
for j = 2:18
horizon_size         = (2^j)+1;
number_of_time_steps = horizon_size+1000;

% Noise generation: Random Walk added to white noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

ireg_time_vector = NaN;
% generate noise signal
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_random_walk = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
noise_signal = ireg_white_noise+ireg_random_walk;

random_walk_time = time_vector(number_of_time_steps)*sort(rand(number_of_time_steps, 1));

% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation interval(s)
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time(s)

% Data Preprocessing into Intervals
% convert irregularly sampled data into weighted regularly sampled data
min_time = 0;
max_time = (number_of_time_steps-1)/sampling_frequency;
[input_data, input_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
    ireg_time_vector, 1/sampling_frequency, min_time, max_time);

% Irregular Dynamic Allan variance
vector_recursive_elapsed_time   = zeros(number_of_time_steps-horizon_size, 1);
vector_brute_force_elapsed_time = zeros(number_of_time_steps-horizon_size, 1);
for i = horizon_size:number_of_time_steps
    if i == horizon_size
        data = input_data(1:horizon_size);
        weights = input_weights(1:horizon_size);
    else
        data = input_data(i-horizon_size:i);
        weights = input_weights(i-horizon_size:i);
    end
    
    % Recursive DAVAR
    if i == horizon_size
        clear fcn_AVAR_dFavarI
    end
    tic
    recursive_davar = fcn_AVAR_dFavarI(data, weights, ...
                      list_of_correlation_intervals); % calculate allan variance
    elapsed_time = toc;
    if i ~= horizon_size
        vector_recursive_elapsed_time(i-horizon_size) = elapsed_time;
    end
    
    % Recursive AVAR
    tic
    if i == horizon_size
        brute_force_davar = fcn_AVAR_favarI(data, weights, ...
            list_of_correlation_intervals); % calculate allan variance
    else
        brute_force_davar = fcn_AVAR_favarI(data(2:end), weights(2:end), ...
            list_of_correlation_intervals); % calculate allan variance
    end
    elapsed_time = toc;
    if i ~= horizon_size
        vector_brute_force_elapsed_time(i-horizon_size) = elapsed_time;
    end
end

time_vector_store(1,j-1) = mean(vector_recursive_elapsed_time);
time_vector_store(2,j-1) = mean(vector_brute_force_elapsed_time);
end

figure(3)
hold on
plot((2.^(2:18)+1), time_vector_store(2,:)./time_vector_store(1,:), 'r', 'LineWidth', 1.2)
grid on
set(gca, 'XScale', 'log')
set(gca, 'YScale', 'log')
xlabel('Horizon size, $N$', 'Interpreter', 'Latex', 'FontSize', 13)
ylabel('Ratio of wall time', 'Interpreter', 'Latex', 'FontSize', 13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
legend('DFAVAR','DFAVAR-I','Location','best', 'Interpreter', 'Latex', 'FontSize', 13)