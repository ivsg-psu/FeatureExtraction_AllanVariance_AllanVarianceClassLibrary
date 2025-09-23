%% script_test_fcn_AVAR_synthesizeIrregularRandomWalk.m
% This script tests the function 'fcn_AVAR_synthesizeIrregularRandomWalk'
%
% Author: Satya Prasad
% Updated: 2025/09/20

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Intialization
rng('default') % set random seeds

%% Example 1-1: Reference (nonuniform_timestamp)
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'nonuniform_timestamp';
upsampling_factor       = [];
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12344); % synthesize random walk

%% Example 1-2: Reference (missing_data)
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25.7;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12345); % synthesize random walk

%% Example 2: Increase 'sampling frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 40; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12346); % synthesize random walk

%% Example 3: Increase 'random walk coefficient'
random_walk_coefficient = 0.05; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12347); % synthesize random walk

%% Example 4: Increase 'upsampling_factor'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 50;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12348); % synthesize random walk

%% Example 5: Error in 'random walk coefficient'
random_walk_coefficient = -0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk

%% Example 6: Error in 'sampling_frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = -20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12350); % synthesize random walk

%% Example 7: Error in 'number_of_time_steps'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000.2;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12351); % synthesize random walk

%% Example 8: Error in 'upsampling_factor'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = -25;
ireg_time_vector        = [];

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12352); % synthesize random walk

%% Example 9: Error in 'ireg_time_vector'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = -1;

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12353); % synthesize random walk
