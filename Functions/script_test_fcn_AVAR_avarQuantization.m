%% script_test_fcn_AVAR_avarQuantization.m
% This script tests 'fcn_AVAR_avarQuantization'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarQuantization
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
quantizationCoefficient = 0.01; % [unit s]
calculated = fcn_AVAR_avarQuantization(quantizationCoefficient,times,-1);
assert(max(abs(calculated./(3*quantizationCoefficient^2./times.^2)-1))<1e-12);
% and it agrees with the rate of a simulated white quantization error
simulated = fcn_AVAR_favar(diff(quantizationCoefficient*randn(2^17+2,1))/0.05,2.^(0:6)',-1);
assert(max(abs(simulated./calculated-1))<0.1);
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

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% Example 1: Quantization Noise
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
    power_spectral_density,sampling_frequency,number_of_time_steps); % synthesize quantization noise

% estimate AVAR
avar_estimated  = fcn_AVAR_avar(rate_quantization_noise(1:end-1),list_of_correlation_intervals,12345);
% actual AVAR
avar_calculated = fcn_AVAR_avarQuantization(quantization_noise_coefficient,...
                    list_of_correlation_time,12346);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12347); % Plot for AVAR
