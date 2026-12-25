%% script_test_fcn_AVAR_avarI.m
% This script tests the function 'fcn_AVAR_avarI'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarI
%   % * Added checks of the numbers, which run before the examples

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

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
% Worked by hand, for intervals 1 and 2. AVAR is half the mean square of
% the difference between neighboring means; the last point is not used.
%   interval 1: differences 1, 2, 3 -> 0.5*(1+4+9)/3 = 7/3
%   interval 2: means 1.5 and 5.5   -> 0.5*4^2/1     = 8
handData = [1; 2; 4; 7; 0];
% The same data, one point per second, must give the same AVAR
handAvar = fcn_AVAR_avarI(handData,(0:4)',[1; 2],1,0,4,-1);
assert(max(abs(handAvar-[7/3; 8]))<1e-12);
fprintf(1,'Number checks passed.\n');
rng('default') % the examples below use the same random numbers as before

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
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 12347); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The data_x input must have')); % the error names the input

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
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 12350); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_interval input must be')); % the error names the input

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
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 12351); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The min_time input must be')); % the error names the input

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
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 12352); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The max_time input must be')); % the error names the input
