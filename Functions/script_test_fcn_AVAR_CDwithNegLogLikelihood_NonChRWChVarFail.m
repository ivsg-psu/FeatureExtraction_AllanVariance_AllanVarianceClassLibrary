%%% script_test_fcn_AVAR_CDwithNegativeLogLikelihood_NonChRWChVarFail.m %%%
%% Purpose
%   The purpose of this script is to shown the need to develop a method to 
%   find change point in a signal with changing white noise properties.
% 
% Author:  Satya Prasad
% Created: 2022/06/09

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Same random walk property but changing white noise
%% Failure case
%% Define inputs and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with same random walk property but changing white noise
time_vector  = sampling_interval*(0:data_length-1)';
random_walk_coefficient = 0.4;
psd_first_half          = 0.0025;
psd_second_half         = 4*psd_first_half;
test_signal  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,sampling_frequency,data_length)+...
               [fcn_AVAR_generateWhiteNoise(psd_first_half,sampling_frequency,true_change_index-1);...
                fcn_AVAR_generateWhiteNoise(psd_second_half,sampling_frequency,data_length-true_change_index+1)];

%% Plots to show that negative log-likelihood is not useful to detect change in variance
list_of_change_points = (4:10:16000)';
[change_index,vector_NLL] = fcn_AVAR_CDwithNegativeLogLikelihood(...
                            test_signal,list_of_change_points);
% Plot to show negative log-likelihood
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(vector_NLL,...
    list_of_change_points,true_change_index,change_index,sampling_interval,...
    'NLL Curve','Negative Log-likelihood',01)

% Plot to show true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,02)
