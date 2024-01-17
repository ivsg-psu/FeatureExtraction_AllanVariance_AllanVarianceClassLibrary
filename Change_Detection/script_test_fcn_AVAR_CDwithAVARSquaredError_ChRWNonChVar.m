%%%%%%%% script_test_fcn_AVAR_CDwithAVARSquaredError_ChRWNonChVar.m %%%%%%%
%% Purpose
%   The purpose of this script is to demonstrate that change in noise
%   properties of a parent signal can be detected by detecting change in 
%   the mean of Allan variance of childs signals formed from the parent signal.
% 
% Author: Satya Prasad
% Dated: 2022/06/10

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Define constants and parameters
rng('default')
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.4; % [unit/sqrt(s)]
sampling_frequency      = 100; % [Hz]
sampling_interval       = 1/sampling_frequency;

number_of_time_steps = 2^14+2;
true_change_index    = 2^13+1;
horizon_length       = 2^10+1;
number_of_horizons   = floor(number_of_time_steps/horizon_length);

%% Signal generation: White Noise and random walk
time_vector     = sampling_interval*(0:number_of_time_steps-1)';
% generate white noise
white_noise     = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                  sampling_frequency,number_of_time_steps);
% generate random walk
random_walk_one = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                  sampling_frequency,true_change_index);
random_walk_two = fcn_AVAR_generateRandomWalk(4*random_walk_coefficient,...
                  sampling_frequency,number_of_time_steps-true_change_index);
% signal with changing variance
test_signal     = white_noise+[random_walk_one; random_walk_two];

%% Change detection treating D/AVAR as a multi-dimensional signal of the original
p = floor(log2(horizon_length-1));
list_of_correlation_intervals = 2.^(0:(p-3))'; % list of correlation intervals
[avar_change_index,davar,squared_error,list_of_change_points] = ...
    fcn_AVAR_CDwithAVARSquaredError(test_signal,horizon_length);

% Plot signal along with allan variance
fcn_AVAR_plotSignalAndSlidingAVAR(test_signal,time_vector,...
    davar,list_of_correlation_intervals,horizon_length,01,02)

% Plot squared error as a function of change point
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(squared_error,...
    list_of_change_points,true_change_index,avar_change_index,...
    sampling_interval,'Squared Error Curve','Squared Error $[Unit^2]$',03)

% Plot true change index along with the detected change index
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,avar_change_index,04)
