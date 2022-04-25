%%%%%%%%%% script_test_fcn_AVAR_compareGeneratedSignalAndSample.m %%%%%%%%%
%% Purpose:
%   The purpose of this script is to test 'fcn_AVAR_generateSignalFromSample'
%   and show examples to generate a signal from noise properties estimated
%   from the AVAR curve of a sample signal.
%
% Author: Satya Prasad (szm888@psu.edu)
% Created: 2022/04/25

%% Prepare the workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('./Datafiles');
addpath('./Functions');
addpath('./Utilities');

%% e.g.1: True: White Noise+Random Walk; Expected: White Noise+Random Walk
% Generate sample signal
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
input_signal_length     = 4097;
output_signal_length    = 70000;
noise_type              = {'wn','rw'};

confidence_coefficient  = 0.95;

input_time   = (0:input_signal_length-1)'/sampling_frequency;
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,input_signal_length); % generate white noise
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,input_signal_length); % generate random walk
input_signal = white_noise+random_walk; % generate input signal

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type); %#ok<ASGLU>

% Plot the output signal
fcn_AVAR_plotNoiseSignal(output_signal,output_time);

% Confidence bounds
p = floor(log2(numel(input_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'rw');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.2: True: White Noise+Random Walk; Expected: White Noise
% Generate sample signal
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
input_signal_length     = 4097;
output_signal_length    = 70000;
noise_type              = {'wn'};

input_time   = (0:input_signal_length-1)'/sampling_frequency;
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,input_signal_length); % generate white noise
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,input_signal_length); % generate random walk
input_signal = white_noise+random_walk; % generate input signal

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type); %#ok<ASGLU>

fcn_AVAR_plotNoiseSignal(output_signal,output_time);

% Confidence bounds
p = floor(log2(numel(input_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'wn');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.3: True: White Noise+Random Walk; Expected: Random Walk
% Generate sample signal
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
input_signal_length     = 4097;
output_signal_length    = 70000;
noise_type              = {'rw'};

input_time   = (0:input_signal_length-1)'/sampling_frequency;
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,input_signal_length); % generate white noise
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,input_signal_length); % generate random walk
input_signal = white_noise+random_walk; % generate input signal

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type); %#ok<ASGLU>

fcn_AVAR_plotNoiseSignal(output_signal,output_time);

% Confidence bounds
p = floor(log2(numel(input_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'rw');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.4: True: White Noise; Expected: White Noise+Random Walk
% Generate sample signal
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
input_signal_length     = 4097;
output_signal_length    = 70000;
noise_type              = {'wn','rw'};

input_time   = (0:input_signal_length-1)'/sampling_frequency;
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,input_signal_length); % generate white noise
input_signal = white_noise; % generate input signal

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type); %#ok<ASGLU>

fcn_AVAR_plotNoiseSignal(output_signal,output_time);

% Confidence bounds
p = floor(log2(numel(input_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'rw');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.5: True: Random Walk; Expected: White Noise+Random Walk
% Generate sample signal
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
input_signal_length     = 4098;
output_signal_length    = 70000;
noise_type              = {'wn','rw'};

input_time   = (0:input_signal_length-1)'/sampling_frequency;
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,input_signal_length); % generate random walk
input_signal = random_walk; % generate input signal

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type); %#ok<ASGLU>

fcn_AVAR_plotNoiseSignal(output_signal,output_time);

% Confidence bounds
p = floor(log2(numel(input_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'rw');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.6: True: GPS Altitude; Expected: White Noise+Random Walk
load('rawData.mat');
input_signal = rawData.Hemisphere_DGPS.altitude;
input_time   = (0:numel(input_signal)-1)'/sampling_frequency;
noise_type   = {'wn','rw'};

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type);

% Confidence bounds
p = floor(log2(numel(output_signal)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
[avar_sample,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(input_signal(1:2^p+1),list_of_correlation_intervals, ...
                                           confidence_coefficient,'rw');
avar_output = fcn_AVAR_favar(output_signal(1:2^p+1),list_of_correlation_intervals);
fcn_AVAR_plotCompareAvarWithBounds('Sample',avar_sample,...
         lower_confidence_curve,upper_confidence_curve,'Generated',...
         avar_output,list_of_correlation_time)

%% e.g.7: True: Unknown; Expected: Random Walk
load('P1moment_2019-05-17_ar.mat');
sampling_frequency   = 500; % [Hz]
number_of_time_steps = size(P1moment.fl,1);
output_signal_length = number_of_time_steps;

input_signal = P1moment.fl;
input_time   = (0:number_of_time_steps-1)'/sampling_frequency;
noise_type   = {'rw'};

% Generate a new signal from the input signal
[output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type);

figure()
clf
plot(input_time,input_signal,'b')
hold on
plot(output_time,output_signal,'r')
grid on
legend('Sample','Generated','Location','best','Interpreter','latex','FontSize',13)
ylabel('Signal $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
