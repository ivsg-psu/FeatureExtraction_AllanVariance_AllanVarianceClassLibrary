%% script_test_fcn_AVAR_synthesizeRandomWalk.m
% This script tests the function 'fcn_AVAR_synthesizeRandomWalk'
%
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/22

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1: Reference
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20.3; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12345); % synthesize random walk

%% Example 2: Increase 'sampling_frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 40; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12346); % synthesize random walk

%% Example 3: Increase 'random_walk_coefficient'
random_walk_coefficient = 0.05; % [unit/sqrt(s)]
sampling_frequency      = 20.3; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12347); % synthesize random walk

%% Example 4: Error in 'random_walk_coefficient'
random_walk_coefficient = -0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12348); % synthesize random walk

%% Example 5: Error in 'sampling_frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = -20; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12349); % synthesize random walk

%% Example 6: Error in 'number_of_time_steps'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000.2;

fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,12350); % synthesize random walk
