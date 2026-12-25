%% script_test_fcn_AVAR_synthesizeRateRamp.m
% This script tests the function 'fcn_AVAR_synthesizeRateRamp'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeRateRamp
%   % * Added checks of the numbers, which run before the examples

%% Prepare worksapce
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
[~,checkRamp,checkTime] = fcn_AVAR_synthesizeRateRamp(1e-8,20,1000,-1);
assert(isequal(size(checkRamp),[1000 1]) && isequal(size(checkTime),[1000 1]));
assert(max(abs(diff(checkRamp)/(1e-8*0.05)-1))<1e-6); % a straight line of the asked slope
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

%% Example 1: Reference
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20.3; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12345); % synthesize rate ramp

%% Example 2: Increase 'sampling_frequency'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 40; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12346); % synthesize rate ramp

%% Example 3: Increase 'rate_ramp_noise_coefficient'
rate_ramp_noise_coefficient = 1e-06; % [unit/s^2]
sampling_frequency          = 20.3; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
    number_of_time_steps,12347); % synthesize rate ramp

%% Example 4: Error in 'rate_ramp_noise_coefficient'
rate_ramp_noise_coefficient = -1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
        number_of_time_steps,12348); % synthesize rate ramp
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The rate_ramp_noise_coefficient input must be')); % the error names the input

%% Example 5: Error in 'sampling_frequency'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = -20; % [Hz]
number_of_time_steps        = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
        number_of_time_steps,12348); % synthesize rate ramp
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example 6: Error in 'number_of_time_steps'
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 1000.2;

messageText = '';
try
    fcn_AVAR_synthesizeRateRamp(rate_ramp_noise_coefficient,sampling_frequency,...
        number_of_time_steps,12348); % synthesize rate ramp
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input
