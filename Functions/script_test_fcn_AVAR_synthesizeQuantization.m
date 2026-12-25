%% script_test_fcn_AVAR_synthesizeQuantization.m
% This script tests 'fcn_AVAR_synthesizeQuantization'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeQuantization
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
[checkNoise,~,checkCoefficient,checkTime] = ...
    fcn_AVAR_synthesizeQuantization(1,3,1,(0.01*3)^2,20.3,1e5,-1);
assert(isequal(size(checkNoise),[1e5 1]) && isequal(size(checkTime),[1e5 1]));
% The error is at most half a step, and step = coefficient*sqrt(12)
assert(max(abs(checkNoise))<=checkCoefficient*sqrt(12)/2*(1+1e-9));
assert(abs(std(checkNoise)/checkCoefficient-1)<0.05);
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
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12345);

%% Example 2: Increase 'signal_amplitude'
K = 1; % Should be in the range (1,2)
signal_amplitude = 6;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12346);

%% Example 3: Increase 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 2;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12347);

%% Example 4: Increase 'power_spectral_density'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = 2*(0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12348);

%% Example 5: Increase 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 40; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12349);

%% Example 6: Increase 'K'
K = 1.5; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12350);

%% Example 7: Error in 'K'
K = 3; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 100;

fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps,12351);

%% Example 8: Error in 'signal_amplitude'
K = 1; % Should be in the range (1,2)
signal_amplitude = -3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

messageText = '';
try
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
        power_spectral_density,sampling_frequency,number_of_time_steps,12351);
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The signal_amplitude input must be')); % the error names the input

%% Example 9: Error in 'signal_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = -1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

messageText = '';
try
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
        power_spectral_density,sampling_frequency,number_of_time_steps,12351);
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The signal_frequency input must be')); % the error names the input

%% Example 10: Error in 'power_spectral_density'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = -(0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
number_of_time_steps   = 100;

messageText = '';
try
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
        power_spectral_density,sampling_frequency,number_of_time_steps,12351);
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The power_spectral_density input must be')); % the error names the input

%% Example 11: Error in 'sampling_frequency'
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = -20.3; % [Hz]
number_of_time_steps   = 100;

messageText = '';
try
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
        power_spectral_density,sampling_frequency,number_of_time_steps,12351);
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input
