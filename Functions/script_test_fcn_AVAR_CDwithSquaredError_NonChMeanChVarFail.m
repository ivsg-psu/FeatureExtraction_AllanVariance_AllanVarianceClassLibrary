%%%%%%% script_test_fcn_AVAR_CDwithSquaredError_NonChMeanChVarFail.m %%%%%%
%% Purpose
%   The purpose of this script is to find change point in a signal with
%   changing variance but constant mean using Squared Error. (Failure)
% 
% Author:  Satya Prasad
% Created: 2022/06/09

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Constant mean and changing variance
%% Failure: Squared Error
%% Define inputs and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with constant mean and changing variance
time_vector          = sampling_interval*(0:data_length-1)';
variance_first_half  = 0.01;
variance_second_half = 0.1;
test_signal  = [normrnd(0,sqrt(variance_first_half),[true_change_index-1,1]);...
                normrnd(0,sqrt(variance_second_half),[data_length-true_change_index+1,1])];

%% Plots to show that squared error is not useful to detect change in variance
list_of_change_points = (1:1:numel(test_signal))';
[change_index,squared_error] = fcn_AVAR_CDwithSquaredError(...
                                        test_signal,list_of_change_points);
% Plot of squared error as a function of change point
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(squared_error,...
    list_of_change_points,true_change_index,change_index,sampling_interval,...
    'Squared Error Curve','Squared Error $[Unit^2]$',01)
ylim([872.1 872.6])

% Plot the signal with both true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,02)
