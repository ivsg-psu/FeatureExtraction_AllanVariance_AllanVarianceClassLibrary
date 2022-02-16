%% script_test_fcn_AVAR_avarSinusoid.m
% This script tests 'fcn_AVAR_avarSinusoid'
%
% This script was written on 2021_11_26 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Intialization
number_of_time_steps = 2^20+1;
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals

%% Example 1: Sinusoid
amplitude = 1; % [Unit]
sine_freq = 10; % [Hz]
angular_freq = 2*pi*sine_freq; % [rad/s]
sampling_frequency = 10*sine_freq; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

%% Signal generation
time_vector = ((0:number_of_time_steps-1)')/sampling_frequency;
sample_sinusoid = amplitude*sin(angular_freq*time_vector);
sample_sinusoid = sample_sinusoid(1:2^p+1);

%% Estimate AVAR
avar_estimated  = fcn_AVAR_favar(sample_sinusoid,list_of_correlation_intervals); % estimate AVAR
avar_calculated = fcn_AVAR_avarSinusoid(amplitude,angular_freq,list_of_correlation_time,12345); % actual AVAR

%% Plots
fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,12346); % Plot for AVAR
