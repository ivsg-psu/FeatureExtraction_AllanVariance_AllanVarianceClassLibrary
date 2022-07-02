%%%% script_test_fcn_AVAR_CDwithSuccessiveDifference_ChMeanNZVarFail.m %%%%
%% Purpose
%   The purpose of this script is to find change point in a signal with 
%   non-zero variance using Successive Differences. (Failure)
% 
% Author:  Satya Prasad
% Created: 2022/06/08

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Successive Difference: Changing mean and constant non-zero variance
%% Failure case
%% Define input and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with changing mean and constant non-zero variance
time_vector       = sampling_interval*(0:data_length-1)';
mean_first_half   = 0;
mean_second_half  = 1;
variance_complete = 0.01;
test_signal       = [mean_first_half*ones(true_change_index-1,1);...
                     mean_second_half*ones(data_length-true_change_index+1,1)]+...
                    normrnd(0,sqrt(variance_complete),[data_length,1]);

%% Find the change point using 'Successive Difference'
threshold    = 4.5*sqrt(variance_complete);
change_index = fcn_AVAR_CDwithSuccessiveDifferences(test_signal,threshold);

%% Plot the results
% Plot the signal with true change index
fcn_AVAR_plotSignalWithTrueChangePoint(test_signal,time_vector,...
    true_change_index,01)

% Plot the signal with true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,02)
