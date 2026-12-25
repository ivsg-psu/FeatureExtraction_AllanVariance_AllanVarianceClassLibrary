%% script_test_fcn_AVAR_avarNumericalConfidenceCurves.m
% This script tests 'fcn_AVAR_avarNumericalConfidenceCurves' on different type of noise signals
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/20

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarNumericalConfidenceCurves
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarNumericalConfidenceCurves
%   % * Added cases for trimmed data, too long intervals or bad times

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0'); % functions called inside read this
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
% With 1000 simulations the range must be close to the one from formulas
checkList   = [1; 2; 4; 8];
checkSignal = sqrt(0.0025*20)*randn(1025,1);
checkProperties.power_spectral_density = 0.0025; % [unit^2 s]
checkProperties.sampling_frequency     = 20;     % [Hz]
[~,lowerCurve,upperCurve] = fcn_AVAR_avarNumericalConfidenceCurves( ...
    checkSignal,checkList,0.95,'wn',checkProperties,1000,-1);
[~,lowerFormula,upperFormula] = fcn_AVAR_avarEmpiricalConfidenceCurves( ...
    checkSignal,checkList,0.95,'wn',-1);
assert(max(abs(lowerCurve./lowerFormula-1))<0.1 && max(abs(upperCurve./upperFormula-1))<0.1);
% BUG case: when data is trimmed (here from 1000 to 513 points), the caller's
% interval list was replaced by another, longer one
savedWarnings = warning('off','all'); % the trimming warning is expected here
checkList = 2.^(0:9)';
[checkAvar,lowerCurve,upperCurve] = fcn_AVAR_avarNumericalConfidenceCurves( ...
    randn(1000,1),checkList,0.95,'wn',checkProperties,5,-1);
% The outputs match the list; NaN where an interval does not fit
assert(isequal(isnan([checkAvar lowerCurve upperCurve]),repmat(2*checkList>=513,1,3)));
warning(savedWarnings);
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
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
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% Example 1: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'wn';
noise_properties.power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
noise_properties.sampling_frequency   = 20; % [Hz]
number_of_simulations  = 100;

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(white_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12345);

%% Example 2: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'rw';
noise_properties.random_walk_coefficient = 0.025; % [unit/sqrt(s)]
noise_properties.sampling_frequency      = 20; % [Hz]
number_of_simulations  = 100;

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize random walk
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(random_walk,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12346);

%% Example 3: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency      = 0.01; % [Hz]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'fn';
noise_properties.flicker_noise_coefficient = 0.0224; % [unit/s]
noise_properties.flicker_frequency         = 0.01; % [Hz]
noise_properties.sampling_frequency        = 20; % [Hz]
number_of_simulations  = 100;

[~,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps);
flicker_noise = flicker_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(flicker_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12347);

%% Example 4: Rate random walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'rrw';
noise_properties.rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
noise_properties.sampling_frequency           = 20; % [Hz]

[~,random_walk,~] = fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(random_walk,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12348);

%% Example 5: Quantizatiion noise
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'qn';
noise_properties.K = 1; % Should be in the range (1,2)
noise_properties.signal_amplitude = 3;
noise_properties.signal_frequency = 1;
noise_properties.power_spectral_density = (0.01*signal_amplitude)^2;
noise_properties.sampling_frequency     = 20.3; % [Hz]

[quantization_noise,~,~,~] = fcn_AVAR_synthesizeQuantization(K,signal_amplitude,...
    signal_frequency,power_spectral_density,sampling_frequency,number_of_time_steps);
quantization_noise = quantization_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(quantization_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12349);
