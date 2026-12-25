%% script_test_fcn_AVAR_synthesizeWhiteNoise.m
% This script tests the function 'fcn_AVAR_synthesizeWhiteNoise'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeWhiteNoise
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
[checkNoise,checkTime] = fcn_AVAR_synthesizeWhiteNoise(0.0025,20,1e5,-1);
assert(isequal(size(checkNoise),[1e5 1]) && isequal(size(checkTime),[1e5 1]));
assert(max(abs(diff(checkTime)-0.05))<1e-9);     % one point every 1/20 s
assert(abs(var(checkNoise)/(0.0025*20)-1)<0.05); % variance = psd*frequency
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
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20.3; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12345); % synthesize white noise

%% Example 2: Increase 'power_spectral_density'
power_spectral_density = 0.005; % PSD of white noise [unit^2-s]
sampling_frequency   = 20.3; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12346); % synthesize white noise

%% Example 3: Increase 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 40; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,12347); % synthesize white noise

%% Example 4: Error in 'power_spectral_density'
power_spectral_density = -0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,12348); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The power_spectral_density input must be')); % the error names the input

%% Example 5: Error in 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = -20; % [Hz]
number_of_time_steps = 1000;

messageText = '';
try
    fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,12348); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example 6: Error in 'number_of_time_steps'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000.2;

messageText = '';
try
    fcn_AVAR_synthesizeWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,12348); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input
