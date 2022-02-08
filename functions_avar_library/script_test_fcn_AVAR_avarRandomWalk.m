%% script_test_fcn_AVAR_avarRandomWalk.m
% This script tests 'fcn_AVAR_avarRandomWalk'
%
% This script was written on 2021_05_28 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: Regularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
% estimate AVAR
avar_estimate = fcn_AVAR_avar(random_walk, list_of_correlation_intervals); % Normal
favar_estimate = fcn_AVAR_favar(random_walk, list_of_correlation_intervals); % Favar
% actual AVAR
avar_actual = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Actual',avar_actual,'AVAR',avar_estimate,...
                         list_of_correlation_time,12346); % Plot for AVAR
fcn_AVAR_plotCompareAvar('Actual',avar_actual,'FAVAR',favar_estimate,...
                         list_of_correlation_time,12347); % Plot for AVAR

%% Example 2: Irregularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
% estimate AVAR
avar_estimate = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, ...
    sampling_interval, min_time, max_time); % calculate allan variance of irregularly sampled data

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
favar_estimate = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals); % calculate allan variance of irregularly sampled data using FAVAR

% actual AVAR
avar_actual = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Actual',avar_actual,'AVAR-I',avar_estimate,...
                         list_of_correlation_time,12348); % Plot for AVAR
fcn_AVAR_plotCompareAvar('Actual',avar_actual,'FAVAR-I',favar_estimate,...
                         list_of_correlation_time,12349); % Plot for AVAR