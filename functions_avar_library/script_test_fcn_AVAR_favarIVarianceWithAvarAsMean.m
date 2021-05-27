%% script_test_fcn_AVAR_favarIVarianceWithAvarAsMean.m
% This script tests the function 'fcn_AVAR_favarIVarianceWithAvarAsMean'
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

number_of_time_steps = 16385; % Length of the data
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
mean_white_noise       = 0; % mean of white noise
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

time_vector = (1/sampling_frequency)*(0:number_of_time_steps-1)';
length_of_input_data = length(ireg_white_noise); % length of the input data
data    = nan(length_of_input_data,1); % initialize input data
weights = nan(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i) & ...
                                     ireg_time_vector<time_vector(i+1));
    else
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i));
    end
    weights(i) = numel(temp_data);
    if isempty(temp_data)
        data(i) = 0;
    else
        data(i) = mean(temp_data);
    end
end % END: for loop over the all the data
fcn_AVAR_favarIVarianceWithAvarAsMean(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
upsampling_factor       = 25;
ireg_time_vector        = NaN;
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

time_vector = (1/sampling_frequency)*(0:number_of_time_steps-1)';
length_of_input_data = length(ireg_random_walk); % length of the input data
data    = nan(length_of_input_data,1); % initialize input data
weights = nan(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        temp_data = ireg_random_walk(ireg_time_vector>=time_vector(i) & ...
                                     ireg_time_vector<time_vector(i+1));
    else
        temp_data = ireg_random_walk(ireg_time_vector>=time_vector(i));
    end
    weights(i) = numel(temp_data);
    if ~isempty(temp_data)
        data(i) = mean(temp_data);
    else
        data(i) = 0;
    end
end % END: for loop over the all the data
fcn_AVAR_favarIVarianceWithAvarAsMean(data, weights, list_of_correlation_intervals, 12346); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 3: Error in 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
mean_white_noise       = 0; % mean of white noise
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

time_vector = (1/sampling_frequency)*(0:number_of_time_steps-1)';
length_of_input_data = length(ireg_white_noise); % length of the input data
data    = nan(length_of_input_data,1); % initialize input data
weights = nan(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i) & ...
                                     ireg_time_vector<time_vector(i+1));
    else
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i));
    end
    weights(i) = numel(temp_data);
    if ~isempty(temp_data)
        data(i) = mean(temp_data);
    else
        data(i) = 0;
    end
end % END: for loop over the all the data
data = [data; 1];
fcn_AVAR_favarIVarianceWithAvarAsMean(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 4: Error in 'weights'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
mean_white_noise       = 0; % mean of white noise
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

time_vector = (1/sampling_frequency)*(0:number_of_time_steps-1)';
length_of_input_data = length(ireg_white_noise); % length of the input data
data    = nan(length_of_input_data,1); % initialize input data
weights = nan(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i) & ...
                                     ireg_time_vector<time_vector(i+1));
    else
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i));
    end
    weights(i) = numel(temp_data);
    if ~isempty(temp_data)
        data(i) = mean(temp_data);
    else
        data(i) = 0;
    end
end % END: for loop over the all the data
weights = [weights; 1];
fcn_AVAR_favarIVarianceWithAvarAsMean(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 5: Error in 'list_of_correlation_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
mean_white_noise       = 0; % mean of white noise
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, mean_white_noise, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

time_vector = (1/sampling_frequency)*(0:number_of_time_steps-1)';
length_of_input_data = length(ireg_white_noise); % length of the input data
data    = nan(length_of_input_data,1); % initialize input data
weights = nan(length_of_input_data,1); % initialize input weights
for i = 1:length_of_input_data
    if i < length_of_input_data
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i) & ...
                                     ireg_time_vector<time_vector(i+1));
    else
        temp_data = ireg_white_noise(ireg_time_vector>=time_vector(i));
    end
    weights(i) = numel(temp_data);
    if ~isempty(temp_data)
        data(i) = mean(temp_data);
    else
        data(i) = 0;
    end
end % END: for loop over the all the data
list_of_correlation_intervals = [list_of_correlation_intervals; 100];
fcn_AVAR_favarIVarianceWithAvarAsMean(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR
