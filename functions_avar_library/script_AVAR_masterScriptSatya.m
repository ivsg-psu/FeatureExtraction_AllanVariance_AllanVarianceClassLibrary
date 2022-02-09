%% Script to plot all the AVAR related results in Satya's thesis/papers
% 
% This script was written on 2022_02_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Regularly Sampled White Noise
rng('default') % Intialization

power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;

fcn_AVAR_generateWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, 01); % generate white noise

%% Regularly Sampled Random Walk
rng('default') % Intialization

random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, 02); % generate random walk

%% Irregularly Sampled White Noise
rng('default') % Intialization

power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
upsampling_factor    = 25;
ireg_time_vector     = NaN;

fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 03); % generate white noise

%% Irregularly Sampled Random Walk
rng('default') % Intialization

random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
upsampling_factor       = 25;
ireg_time_vector        = NaN;

fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 04); % generate random walk

%% Allan Variance of Regularly Sampled Data
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
sampling_frequency = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

%%% White Noise
rng('default') % Intialization
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]

White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
% estimate allan variance using data
estimated_avar  = fcn_AVAR_avar(White_Noise, list_of_correlation_intervals);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvar('Estimated AVAR', estimated_avar, ...
                         'Calculated AVAR', calculated_avar, ...
                         list_of_correlation_time, 05)

%%% Random Walk
rng('default') % Intialization
random_walk_coefficient = 0.025; % [unit/sqrt(s)]

Random_Walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
% estimate allan variance using data
estimated_avar  = fcn_AVAR_avar(Random_Walk, list_of_correlation_intervals);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvar('Estimated AVAR', estimated_avar, ...
                         'Calculated AVAR', calculated_avar, ...
                         list_of_correlation_time, 06)

%% Allan Variance of Irregularly Sampled Data
number_of_time_steps = 2049;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals

%%% White Noise
rng('default') % Intialization
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = NaN;
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval        = 1/sampling_frequency;
min_time = 0.0;
max_time = sampling_interval*(number_of_time_steps-1);

% estimate allan variance using data
estimated_avar = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, ...
                 sampling_interval, min_time, max_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvar('Estimated AVAR-I', estimated_avar, ...
                         'Calculated AVAR', calculated_avar, ...
                         list_of_correlation_time, 07)

%%% Random Walk
rng('default') % Intialization
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval        = 1/sampling_frequency;
min_time = 0.0;
max_time = sampling_interval*(number_of_time_steps-1);

% estimate allan variance using data
estimated_avar = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, ...
                 sampling_interval, min_time, max_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvar('Estimated AVAR-I', estimated_avar, ...
                         'Calculated AVAR', calculated_avar, ...
                         list_of_correlation_time, 08)

%% Confidence Bounds and Noise Characterization
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals

%%% White Noise
rng('default') % set random seeds
power_spectral_density   = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency       = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
confidence_coefficient  = 0.95;
noise_type              = 'wn';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(white_noise, ...
    list_of_correlation_intervals, confidence_coefficient, noise_type);
% estimate noise coefficient
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(estimated_avar, ...
                             list_of_correlation_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(est_power_spectral_density, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvarWithBounds('Estimated AVAR',estimated_avar,...
    lower_confidence_curve,upper_confidence_curve,'Calculated AVAR',...
    calculated_avar,list_of_correlation_time,09)

%%% Random Walk
rng('default') % set random seeds
random_walk_coefficient  = 0.025; % [unit/sqrt(s)]
sampling_frequency       = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% generate random walk
[random_walk, rate_of_random_walk] = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
confidence_coefficient  = 0.95;
noise_type              = 'rw';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(random_walk, ...
    list_of_correlation_intervals, confidence_coefficient, noise_type);

% estimate noise coefficient
avar = fcn_AVAR_avar(rate_of_random_walk, list_of_correlation_intervals);
est_random_walk_coefficient = fcn_AVAR_characterizeRandomWalk(avar, ...
                              list_of_correlation_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvarWithBounds('Estimated AVAR',estimated_avar,...
    lower_confidence_curve,upper_confidence_curve,'Calculated AVAR',...
    calculated_avar,list_of_correlation_time,10)

%% Fast Allan Variance of Regularly Sampled Data
rng('default') % set random seeds

random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 2^12+1;

% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(number_of_time_steps-2^p:number_of_time_steps);
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_AVAR_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
avar  = fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance using AVAR algorithm

fcn_AVAR_plotCompareAvar2('FAVAR', favar, 'AVAR', avar, ...
                          list_of_correlation_time, 11)

%% Fast Allan Variance of Irregularly Sampled Data
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 2^12+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

% generate noise signal
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_random_walk = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
noise_signal = ireg_white_noise+ireg_random_walk;

% convert irregularly sampled data into weighted regularly sampled data
min_time = 0;
max_time = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
    ireg_time_vector, 1/sampling_frequency, min_time, max_time);

% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
avar  = fcn_AVAR_avarI(noise_signal, ireg_time_vector, list_of_correlation_time, ...
        sampling_interval, min_time, max_time);
fcn_AVAR_plotCompareAvar2('FAVAR-I', favar, 'AVAR-I', avar, ...
                          list_of_correlation_time, 12)

%% Optimal interval
rng('default') % set random seeds
% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 65537;

% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
reg_noise_signal  = random_walk+white_noise; % random walk plus white noise (regularly sampled)

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals

% Allan Variance: FAVAR
reg_favar = fcn_AVAR_favar(reg_noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals, 13);
