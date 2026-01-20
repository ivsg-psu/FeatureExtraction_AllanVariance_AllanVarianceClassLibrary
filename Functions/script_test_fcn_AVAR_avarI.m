%% script_test_fcn_AVAR_avarI.m
% This script tests the function 'fcn_AVAR_avarI'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','1');

%% Intialization
rng('default') % set random seeds

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DEMO figures start with 12345
number_of_time_steps = 2^15+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals
synthesis_method = 'missing_data';

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12345); % calculate allan variance of irregularly sampled data

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12346); % calculate allan variance of irregularly sampled data

%% Example 3: Error in 'data_x'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = [ireg_white_noise, ireg_white_noise];
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12347); % calculate allan variance of irregularly sampled data

%% Example 4: Error in 'data_t'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = -ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12348); % calculate allan variance of irregularly sampled data

%% Example 5: Error in 'list_of_correlation_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time= [list_of_correlation_intervals, ...
    list_of_correlation_intervals]/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12349); % calculate allan variance of irregularly sampled data

%% Example 6: Error in 'sampling_interval'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = -1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12350); % calculate allan variance of irregularly sampled data

%% Example 7: Error in 'min_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = -1;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12351); % calculate allan variance of irregularly sampled data

%% Example 8: Error in 'max_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = -1;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12352); % calculate allan variance of irregularly sampled data
