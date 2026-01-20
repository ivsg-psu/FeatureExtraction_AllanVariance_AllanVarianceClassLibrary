%% script_test_fcn_AVAR_avarWhiteNoise.m
% This script tests 'fcn_AVAR_avarWhiteNoise'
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

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
% estimate AVAR
avar_estimated  = fcn_AVAR_avar(white_noise, list_of_correlation_intervals, 12345);
% actual AVAR
avar_calculated = fcn_AVAR_avarWhiteNoise(power_spectral_density, list_of_correlation_time, 12346);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
