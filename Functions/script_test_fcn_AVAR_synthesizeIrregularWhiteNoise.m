%% script_test_fcn_AVAR_synthesizeIrregularWhiteNoise.m
% This script tests the function 'fcn_AVAR_synthesizeIrregularWhiteNoise'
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
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'nonuniform_timestamp';
upsampling_factor    = [];
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12344); % synthesize white noise

%% Example 1-2: Reference (missing_data)
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12345); % synthesize white noise

%% Example 2: Increase 'power_spectral_density'
power_spectral_density = 0.005; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12346); % synthesize white noise

%% Example 3: Increase 'upsampling_factor'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 50;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12347); % synthesize white noise

%% Example 4: Increase 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 40; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12348); % synthesize white noise

%% Example 5: Error in 'power_spectral_density'
power_spectral_density = -0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise

%% Example 6: Error in 'number_of_time_steps'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000.2;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12350); % synthesize white noise

%% Example 7: Error in 'upsampling_factor'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = -25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12351); % synthesize white noise

%% Example 8: Error in 'ireg_time_vector'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = -1;

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12352); % synthesize white noise

%% Example 9: Error in 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = -20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12353); % synthesize white noise
