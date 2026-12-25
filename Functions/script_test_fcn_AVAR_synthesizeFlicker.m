%% script_test_fcn_AVAR_synthesizeFlicker.m
% This script tests 'fcn_AVAR_synthesizeFlicker'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeFlicker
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
[~,checkFlicker,checkTime] = fcn_AVAR_synthesizeFlicker(0.0224,0.01,20,2^17+1,-1);
assert(isequal(size(checkFlicker),[2^17+1 1]) && isequal(size(checkTime),[2^17+1 1]));
% The AVAR of flicker noise is flat, at (2*log(2)/pi)*coefficient^2
checkAvar = fcn_AVAR_favar(checkFlicker,2.^(3:6)',-1);
assert(max(abs(checkAvar/((2*log(2)/pi)*0.0224^2)-1))<0.15);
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
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12345); % synthesize flicker noise

%% Example 2: Increase 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 40; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12346); % synthesize flicker noise

%% Example 3: Increase 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.02; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12347); % synthesize flicker noise

%% Example 4: Increase 'flicker_noise_coefficient'
flicker_noise_coefficient = 0.0448; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20.3; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,12348); % synthesize flicker noise

%% Example 5: Error in 'flicker_noise_coefficient'
flicker_noise_coefficient = -0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
        sampling_frequency,number_of_time_steps,12349); % synthesize flicker noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The flicker_noise_coefficient input must be')); % the error names the input

%% Example 6: Error in 'flicker_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = -0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
        sampling_frequency,number_of_time_steps,12349); % synthesize flicker noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The flicker_frequency input must be')); % the error names the input

%% Example 7: Error in 'sampling_frequency'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = -20; % [Hz]
number_of_time_steps      = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
        sampling_frequency,number_of_time_steps,12349); % synthesize flicker noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example 8: Error in 'number_of_time_steps'
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000.2;

messageText = '';
try
    fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
        sampling_frequency,number_of_time_steps,12349); % synthesize flicker noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input
