%% script_test_fcn_AVAR_favar.m
% This script tests 'fcn_AVAR_favar' on different type of noise signals.
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favar
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favar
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
assert(max(abs(fcn_AVAR_favar(handData,[1; 2],-1)-[7/3; 8]))<1e-12);

% BUG case: lists that start above 2 gave wrong values, with no warning
checkData = randn(1025,1);
for firstInterval = [1 2 4 8 16]
    checkList = firstInterval*[1; 2; 4];
    expected  = fcn_AVAR_avar(checkData,checkList,-1); % standard algorithm
    assert(max(abs(fcn_AVAR_favar(checkData,checkList,-1)-expected)./expected)<1e-10);
end

% BUG case: bad data must print the clear message, not "Assertion failed"
data = [1 2; 3 4; 5 6]; % two columns are not allowed
printedText = evalc('fcn_AVAR_favar(data,1);');
assert(contains(printedText,'vector of real numbers, where N >= 3'));
% BUG case: when data is trimmed (here from 1000 to 513 points), the caller's
% interval list was replaced by another, longer one
savedWarnings = warning('off','all'); % the trimming warning is expected here
checkData = randn(1000,1);
expected  = fcn_AVAR_avar(checkData(1:513),[1; 2; 4],-1);
trimmedAvar = fcn_AVAR_favar(checkData,[1; 2; 4],-1);
assert(isequal(size(trimmedAvar),[3 1]) && max(abs(trimmedAvar-expected)./expected)<1e-10);
% BUG case: an interval too long for the data gave 0
% An interval so long that no two of them fit in the data must give NaN
checkList = 2.^(0:9)';
assert(isequal(isnan(fcn_AVAR_favar(checkData,checkList,-1)),2*checkList>=513));
assert(isequal(isnan(fcn_AVAR_favar(checkData(1:513),checkList,-1)),2*checkList>=513));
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
number_of_time_steps = 2^17+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(white_noise, list_of_correlation_intervals, 12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize random walk
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(random_walk, list_of_correlation_intervals, 12346);

%% Example 3: Rate Random Walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency           = 20; % [Hz]

[~,rate_random_walk] = fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps);
rate_random_walk = rate_random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(rate_random_walk, list_of_correlation_intervals, 12347);

%% Example 4: Rate Ramp
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]

[~,rate_ramp] = fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps);
rate_ramp = rate_ramp(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(rate_ramp, list_of_correlation_intervals, 12348);

%% Example 5: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]

[~,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps);
flicker_noise = flicker_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(flicker_noise, list_of_correlation_intervals, 12349);

%% Example 6: Error in input 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
fcn_AVAR_favar([1; white_noise], list_of_correlation_intervals, 12350);

%% Example 7: Error in 'correlations_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_favar(white_noise, [list_of_correlation_intervals; 100], 12351);
