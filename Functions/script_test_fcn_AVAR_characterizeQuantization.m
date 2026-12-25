%% script_test_fcn_AVAR_characterizeQuantization.m
% This script tests the function 'fcn_AVAR_characterizeQuantization'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeQuantization
%   % * Added checks of the numbers, which run before the examples

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
times = 0.05*2.^(0:6)'; % correlation times [s]
% An exact AVAR, 3*coefficient^2/time^2, must give its own coefficient back
assert(abs(fcn_AVAR_characterizeQuantization(3*0.01^2./times.^2,times,-1)/0.01-1)<1e-10);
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

%% Define constants and parameters
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frquency  = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 16385;

%% Noise generation: Quantization Noise
[quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frquency,...
    power_spectral_density,sampling_frequency,number_of_time_steps);

%% Allan variance: Quantization Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_quantization_noise(1:end-1),list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: Quantization Noise
est_quantization_noise_coefficient = fcn_AVAR_characterizeQuantization(avar, ...
                                     list_of_correlation_time,12345); % estimate noise coefficient

fprintf('True quantization noise coeffecient is %d\n', quantization_noise_coefficient)
fprintf('Estimated quantization noise coefficient is %d\n', est_quantization_noise_coefficient);
