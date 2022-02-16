%% script_test_fcn_AVAR_avarRandomWalk.m
% This script tests 'fcn_AVAR_avarRandomWalk'
%
% This script was written on 2021_05_28 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Intialization
rng('default') % set random seeds

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals

%% Example 1: Regularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
% estimate AVAR
avar_estimated = fcn_AVAR_avar(random_walk, list_of_correlation_intervals); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time,12345);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,12346); % Plot for AVAR

%% Example 2: Irregularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
upsampling_factor       = 25;
ireg_time_vector        = NaN;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
min_time = NaN;
max_time = NaN;
% estimate AVAR
avar_estimated  = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, ...
    sampling_interval, min_time, max_time); % calculate allan variance of irregularly sampled data
% actual AVAR
avar_calculated = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time,12347);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,12348); % Plot for AVAR
