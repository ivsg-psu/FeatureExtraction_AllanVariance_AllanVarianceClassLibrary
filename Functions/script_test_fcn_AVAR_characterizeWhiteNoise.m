%% script_test_fcn_AVAR_characterizeWhiteNoise.m
% This script tests the function 'fcn_AVAR_characterizeWhiteNoise'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeWhiteNoise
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
% An exact white-noise AVAR, psd/time, must give its own coefficient back
assert(abs(fcn_AVAR_characterizeWhiteNoise(0.0025./times,times,-1)/0.0025-1)<1e-10);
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
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 20000;

%% Noise generation: White Noise
white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps); % synthesize white noise

%% Allan variance: White Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals); % calculate allan variance

%% Noise characterization: White Noise
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(avar, ...
                             list_of_correlation_time,12345); % estimate noise coefficient

fprintf('White noise is synthesized using a noise coefficient of %d\n', power_spectral_density)
fprintf('Estimated noise coefficient is %d\n', est_power_spectral_density);
