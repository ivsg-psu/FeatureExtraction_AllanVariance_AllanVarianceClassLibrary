%% script_test_fcn_AVAR_plotNoiseSignal.m
% This script tests the function 'fcn_AVAR_plotNoiseSignal'
%
% This script was written on 2022_02_16 by Satya Prasad
% Questions or comments? szm888@psu.edu
% 

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Functions')

%% Intialization
rng('default') % set random seeds

%% Plot Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;

time_vector = (0:number_of_time_steps-1)'/sampling_frequency;
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps); % generate random walk

% Plot Noise Signal
fcn_AVAR_plotNoiseSignal(random_walk,time_vector,12345);
