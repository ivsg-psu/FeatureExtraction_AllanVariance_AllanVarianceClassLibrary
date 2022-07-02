%%%%%%% script_test_fcn_AVAR_CDwithSuccessiveDifference_ChMeanZVar.m %%%%%%
%% Purpose
%   The purpose of this script is to find change point in a signal with 
%   zero variance using Successive Differences.
% 
% Author:  Satya Prasad
% Created: 2022/06/08

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Successive Difference: Changing mean and zero variance
%% Success case
%% Define inputs and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with constant mean and zero variance
time_vector      = sampling_interval*(0:data_length-1)';
mean_first_half  = 0;
mean_second_half = 1;
test_signal      = [mean_first_half*ones(true_change_index-1,1);...
                    mean_second_half*ones(data_length-true_change_index+1,1)];

%% Find the change point using 'Successive Difference'
threshold    = 0;
change_index = fcn_AVAR_CDwithSuccessiveDifferences(test_signal,threshold);

%% Plot the results
% Plot the signal with true change index
fcn_AVAR_plotSignalWithTrueChangePoint(test_signal,time_vector,...
    true_change_index,01)

% Plot the signal with true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,02)
