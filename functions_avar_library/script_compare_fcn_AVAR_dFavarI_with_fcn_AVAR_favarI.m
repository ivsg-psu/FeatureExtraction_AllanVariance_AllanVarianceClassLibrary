%% script_compare_fcn_AVAR_dFavarI_with_fcn_AVAR_favarI.m
% This script compares 'fcn_AVAR_dFavarI' with 'fcn_AVAR_favarI' on a noise signal
% (Random walk + White noise)
%
% This script was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear
close all
clc

%% Intialization
rng('default') % set random seeds

%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 32769;
horizon_size         = 16385;

%% Noise generation: Random Walk
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
ireg_white_noise = fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)

%% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation interval(s)
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time(s)

%% Data Preprocessing into Intervals
input_data    = zeros(number_of_time_steps,1); % initialize input data with zeros
input_weights = zeros(number_of_time_steps,1); % initialize input weights with zeros

for i = 1:number_of_time_steps
    if i < number_of_time_steps
        data = ireg_noise_signal(ireg_time_vector>=time_vector(i) & ireg_time_vector<time_vector(i+1));
    else
        data = ireg_noise_signal(ireg_time_vector>=time_vector(i));
    end
    input_weights(i) = numel(data);
    if ~isempty(data)
        input_data(i) = mean(data);
    end
end % END: for loop over the all the data

%% Dynamic Allan variance of irregularly sampled data
matrix_dfavar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
matrix_favar  = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    if i == horizon_size
        data    = input_data(1:horizon_size);
        weights = input_weights(1:horizon_size);
    else
        data    = input_data(i-horizon_size:i);
        weights = input_weights(i-horizon_size:i);
    end
    
    %% D-FAVAR-I
    dfavar = fcn_AVAR_dFavarI(data, weights, list_of_correlation_intervals); % calculate allan variance
    matrix_dfavar(i-horizon_size+1,:) = dfavar';
    
    %% FAVAR-I
    if i == horizon_size
        clear fcn_favarI
        favar = fcn_AVAR_favarI(data, weights, ...
            list_of_correlation_intervals); % calculate allan variance
    else
        favar = fcn_AVAR_favarI(data(2:end), weights(2:end), ...
            list_of_correlation_intervals); % calculate allan variance
    end
    matrix_favar(i-horizon_size+1,:) = favar';
end

%% Plots
[tau_grid, time_step_grid] = meshgrid(list_of_correlation_time, (horizon_size:number_of_time_steps)); % generate grid of time and station
figure(12345)
clf
subplot(1,2,1)
surf(tau_grid, time_step_grid, matrix_dfavar)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Ydir','reverse')
xlabel('Time Step')
ylabel('Correlation Time [s]')
zlabel('DAVAR')
title('D-FAVAR-I')

subplot(1,2,2)
surf(tau_grid, time_step_grid, matrix_favar)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Ydir','reverse')
xlabel('Time Step')
ylabel('Correlation Time [s]')
zlabel('DAVAR')
title('FAVAR-I')

figure(12346)
clf
plot(list_of_correlation_time, mean(abs(matrix_dfavar-matrix_favar)))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
xlabel('Correlation Time [s]')
ylabel('Mean Absolute Error')
title('D-FAVAR-I - FAVAR-I')
