%% script_compare_fcn_favarI_with_fcn_avarI.m
% This script compares 'fcn_favarI' with 'fcn_avarI' on a noise signal 
% (Random Walk + White Noise)
%
% This script was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
%
% todo:
%   1. Numerical accuracy in the time vector is causing error. Fix it.

%% Prepare workspace
clear all %#ok<CLALL>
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

%% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

[ireg_random_walk, ireg_time_vector] = ...
    fcn_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
ireg_white_noise = fcn_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)
ireg_time_vector = round(ireg_time_vector,3);

%% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

%% Allan variance: Compare AVAR-I with FAVAR-I
sampling_interval = 1/sampling_frequency;
min_time = time_vector(1);
max_time = time_vector(end);
ireg_avar = fcn_avarI(ireg_noise_signal, ireg_time_vector, ...
    list_of_correlation_time, sampling_interval, min_time, max_time); % calculate allan variance using normal algorithm

%%% Data preprocessing into intervals and calculation of weights and average
length_of_input_data = length(ireg_noise_signal); % length of the input data
input_data    = zeros(length_of_input_data,1); % initialize input data
input_weights = zeros(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        data = ireg_noise_signal(ireg_time_vector>=time_vector(i) & ...
                                 ireg_time_vector<time_vector(i+1));
    else
        data = ireg_noise_signal(ireg_time_vector>=time_vector(i));
    end
    input_weights(i) = numel(data);
    if ~isempty(data)
        input_data(i) = mean(data);
    end
end % END: for loop over the all the data
ireg_favar = fcn_favarI(input_data, input_weights, ...
    list_of_correlation_intervals); % calculate allan variance of irregularly sampled data using FAVAR

%% Plots for noise, allan variance
%%%%%%%%%% Plot for noise signal
figure(12345)
clf
plot(ireg_time_vector, ireg_noise_signal)
grid on
xlabel('Time [s]')
ylabel('Measurement')
title('Noise Signal')

%%%%%%%%%% Plot for AVAR
figure(12346)
clf
hold on
plot(list_of_correlation_time, ireg_favar, 'r.', 'Markersize', 13)
plot(list_of_correlation_time, ireg_avar, 'bo', 'Markersize', 13)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance')
xlabel('Correlation Time [s]')
legend('FAVAR-I', 'AVAR-I')

figure(12347)
clf
plot(list_of_correlation_time, abs(ireg_avar-ireg_favar))
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Absolute Error')
xlabel('Correlation Time [s]')