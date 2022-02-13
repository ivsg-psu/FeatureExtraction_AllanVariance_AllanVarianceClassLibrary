%% script_test_fcn_AVAR_avarForClustering.m
% This script tests 'fcn_AVAR_avarForClustering'
%
% This script was written on 2021_07_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
close all
clear
clc

%% Initialization
rng('default')

%% Define inputs and parameters
number_of_child_signals = 20; % number of child signals in the parent signal
number_of_unique_child_signals = 3; % number of unique child signals
length_of_child_signal = 2^10+1; % length of child signal
power_spectral_density = nan(number_of_unique_child_signals,1); % initialize a variable to store PSD
for i = 1:number_of_unique_child_signals
    power_spectral_density(i) = (i^2)*0.025; % PSD of white noise [unit^2 s]
end
sampling_frequency = 20; % [Hz]
sampling_interval = 1/sampling_frequency; % [sec]
mean_white_noise = 0; % mean of white noise

%% Generate noise signal and cluster the data
parent_signal = nan(number_of_child_signals*length_of_child_signal,1); % initialize a variable to store parent signal
for i = 1:number_of_child_signals
    type_of_child_signal = mod(i,number_of_unique_child_signals)+1;
    white_noise = fcn_AVAR_generateWhiteNoise(...
        power_spectral_density(type_of_child_signal), ...
        sampling_frequency, mean_white_noise, length_of_child_signal); % generate white noise
    
    target_indices = ((i-1)*length_of_child_signal+1:i*length_of_child_signal)';
    parent_signal(target_indices) = white_noise;
end

% k-means on AVAR of data
idx_avar = fcn_AVAR_avarForClustering(parent_signal,...
    length_of_child_signal,number_of_unique_child_signals);
% k-means on data
idx_signal = kmeans(parent_signal,number_of_unique_child_signals);

%% Plots
figure(12345)
clf
subplot(2,1,1)
gscatter(sampling_interval*(0:number_of_child_signals*length_of_child_signal-1)', ...
    parent_signal,idx_avar)
grid on
ylabel('Amplitude [Unit]')
xlabel('Time [s]')
title('k-means on AVAR of data')

subplot(2,1,2)
gscatter(sampling_interval*(0:number_of_child_signals*length_of_child_signal-1)', ...
    parent_signal,idx_signal)
grid on
ylabel('Amplitude [Unit]')
xlabel('Time [s]')
title('k-means on data')
