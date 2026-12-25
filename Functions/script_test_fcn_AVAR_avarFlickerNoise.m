%% script_test_fcn_AVAR_avarFlickerNoise.m
% This script tests 'fcn_AVAR_avarFlickerNoise'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarFlickerNoise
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
times = 0.05*2.^(0:6)'; % correlation times [s]
flickerCoefficient = 0.0224; % [unit/s]
calculated = fcn_AVAR_avarFlickerNoise(flickerCoefficient,times,-1);
assert(max(abs(calculated-(2*log(2)/pi)*flickerCoefficient^2))<1e-15); % the same at every time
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

number_of_time_steps = 2^17+1;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% Example 1: Regularly Sampled Flicker Noise
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 200; % [Hz]
list_of_correlation_time  = list_of_correlation_intervals/sampling_frequency;

[bias_instability,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, ...
    flicker_frequency, sampling_frequency, number_of_time_steps, 12344); % synthesize flicker noise

% estimate AVAR
avar_estimated = fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals, 12345); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarFlickerNoise(flicker_noise_coefficient, ...
    list_of_correlation_time,12346);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
