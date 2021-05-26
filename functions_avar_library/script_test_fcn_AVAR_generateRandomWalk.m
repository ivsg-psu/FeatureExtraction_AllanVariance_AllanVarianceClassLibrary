%% script_test_fcn_AVAR_generateRandomWalk.m
% This script tests the function 'fcn_AVAR_generateRandomWalk'
%
% This script was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps, 12345); % generate random walk

%% Example 2: Increase 'sampling frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 40; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps, 12346); % generate random walk

%% Example 3: Increase 'random walk coefficient'
random_walk_coefficient = 0.05; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps, 12347); % generate random walk

%% Example 4: Error in 'random walk coefficient'
random_walk_coefficient = -0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps); % generate random walk

%% Example 5: Error in 'sampling_frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = -20; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps); % generate random walk

%% Example 6: Error in 'mean_white_noise'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 'a'; % mean of white noise
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps); % generate random walk

%% Example 7: Error in 'number_of_time_steps'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
mean_white_noise        = 0; % mean of white noise
number_of_time_steps    = 1000.2;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    mean_white_noise, number_of_time_steps); % generate random walk
