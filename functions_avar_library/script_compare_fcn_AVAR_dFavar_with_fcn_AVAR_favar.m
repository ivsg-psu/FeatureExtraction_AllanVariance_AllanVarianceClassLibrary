%% script_compare_fcn_AVAR_dFavar_with_fcn_AVAR_favar.m
% This script comares 'fcn_AVAR_dFavar' with 'fcn_AVAR_favar' on a noise signal 
% (Random Walk + White Noise)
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

number_of_time_steps = 65537;
horizon_size         = 32769; % (2^p + 1) form

%% Noise generation: Random Walk + White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

%% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

%% Dynamic Allan variance: D-FAVAR
matrix_dfavar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    if i == horizon_size
        clear fcn_AVAR_dFavar;
        data = noise_signal(1:horizon_size);
    else
        data = noise_signal(i-horizon_size:i);
    end
    dfavar = fcn_AVAR_dFavar(data, list_of_correlation_intervals); % calculate allan variance
    matrix_dfavar(i-horizon_size+1,:) = dfavar';
end

%% Dynamic Allan variance: FAVAR
matrix_davar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    data  = noise_signal(i-horizon_size+1:i);
    davar = fcn_AVAR_favar(data, list_of_correlation_intervals); % calculate allan variance
    matrix_davar(i-horizon_size+1,:) = davar';
end

%% Plots
[tau_grid, time_step_grid] = meshgrid(list_of_correlation_time, (horizon_size:number_of_time_steps)); % generate grid of time and station
figure(12345)
subplot(1,2,1)
surf(tau_grid, time_step_grid, matrix_dfavar)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Ydir','reverse')
xlabel('Time Step')
ylabel('Correlation Time [s]')
zlabel('DAVAR')
title('D-FAVAR')

subplot(1,2,2)
surf(tau_grid, time_step_grid, matrix_davar)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Ydir','reverse')
xlabel('Time Step')
ylabel('Correlation Time [s]')
zlabel('DAVAR')
title('FAVAR')

figure(12346)
plot(list_of_correlation_time, mean(abs(matrix_dfavar-matrix_davar)))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
xlabel('Correlation Time [s]')
ylabel('Mean Absolute Error')
title('DFAVAR - FAVAR')
