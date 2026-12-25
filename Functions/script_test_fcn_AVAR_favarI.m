%% script_test_fcn_AVAR_favarI.m
% This script tests the function 'fcn_AVAR_favarI'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * Added cases for trimmed data, too long intervals or bad times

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
assert(max(abs(fcn_AVAR_favarI(handData,ones(5,1),[1; 2],-1)-[7/3; 8]))<1e-12);
% With 2 samples in the third step, interval 1 has weights 1, 2, 2:
%   0.5*(1*1 + 2*4 + 2*9)/(1+2+2) = 2.7
assert(abs(fcn_AVAR_favarI(handData,[1; 1; 2; 1; 1],1,-1)-2.7)<1e-12);

% BUG case: lists that start above 2 gave wrong values, with no warning
checkData = randn(1025,1);
for firstInterval = [1 2 4 8 16]
    checkList = firstInterval*[1; 2; 4];
    expected  = fcn_AVAR_avar(checkData,checkList,-1); % standard algorithm
    fastAvar  = fcn_AVAR_favarI(checkData,ones(1025,1),checkList,-1);
    assert(max(abs(fastAvar-expected)./expected)<1e-10);
end
% BUG case: when data is trimmed (here from 1000 to 513 points), the caller's
% interval list was replaced by another, longer one
savedWarnings = warning('off','all'); % the trimming warning is expected here
checkData = randn(1000,1);
expected  = fcn_AVAR_avar(checkData(1:513),[1; 2; 4],-1);
trimmedAvar = fcn_AVAR_favarI(checkData,ones(1000,1),[1; 2; 4],-1);
assert(isequal(size(trimmedAvar),[3 1]) && max(abs(trimmedAvar-expected)./expected)<1e-10);
% BUG case: an interval too long for the data gave 0
% An interval so long that no two of them fit in the data must give NaN
checkList = 2.^(0:9)';
assert(isequal(isnan(fcn_AVAR_favarI(checkData,ones(1000,1),checkList,-1)),2*checkList>=513));
warning(savedWarnings);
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
number_of_time_steps = 2^15+1; % Length of the data
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize random walk

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_random_walk, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12346); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 3: Error in 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
data = [data; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12347); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 4: Error in 'weights'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
weights = [weights; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12348); % calculate allan variance of irregularly sampled data using FAVAR

%% Example 5: Error in 'list_of_correlation_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
list_of_correlation_intervals = [list_of_correlation_intervals; 100];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12349); % calculate allan variance of irregularly sampled data using FAVAR
