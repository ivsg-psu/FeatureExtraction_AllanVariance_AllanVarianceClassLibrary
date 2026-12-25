%% script_test_fcn_AVAR_synthesizeIrregularRandomWalk.m
% This script tests the function 'fcn_AVAR_synthesizeIrregularRandomWalk'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeIrregularRandomWalk
%   % * Added checks of the numbers, which run before the examples

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','1');

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
[checkWalk,checkTime] = fcn_AVAR_synthesizeIrregularRandomWalk(0.025,20,1e5,'missing_data',25,[],-1);
assert(isequal(size(checkWalk),[1e5 1]) && isequal(size(checkTime),[1e5 1]));
assert(all(diff(checkTime)>=0)); % times never go back
% The mean square step is coefficient^2 times the mean time between points
assert(abs(mean(diff(checkWalk).^2)/(0.025^2*mean(diff(checkTime)))-1)<0.05);
fprintf(1,'Number checks passed.\n');
rng('default') % the examples below use the same random numbers as before

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DEMO figures start with 12344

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

messageText = '';
try
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The random_walk_coefficient input must be')); % the error names the input

%% Example 6: Error in 'sampling_frequency'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = -20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example 7: Error in 'number_of_time_steps'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000.2;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input

%% Example 8: Error in 'upsampling_factor'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = -25;
ireg_time_vector        = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The upsampling_factor input must be')); % the error names the input

%% Example 9: Error in 'ireg_time_vector'
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = -1;

fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize random walk
