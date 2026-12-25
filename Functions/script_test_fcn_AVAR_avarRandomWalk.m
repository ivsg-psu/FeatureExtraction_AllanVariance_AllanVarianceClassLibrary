%% script_test_fcn_AVAR_avarRandomWalk.m
% This script tests 'fcn_AVAR_avarRandomWalk'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarRandomWalk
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
times = 0.05*2.^(0:6)'; % correlation times [s]
walkCoefficient = 0.025; % [unit/sqrt(s)]
calculated = fcn_AVAR_avarRandomWalk(walkCoefficient,times,-1);
assert(max(abs(calculated-walkCoefficient^2*times/3))<1e-15);
% and it agrees with a simulated random walk. The formula is for
% continuous time, so intervals below 8 samples are left out.
simulated = fcn_AVAR_favar(cumsum(walkCoefficient*sqrt(0.05)*randn(2^17+1,1)),2.^(0:6)',-1);
assert(max(abs(simulated(4:7)./calculated(4:7)-1))<0.15);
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

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
number_of_time_steps = 2^p+1;
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% Example 1: Regularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize random walk
% estimate AVAR
avar_estimated = fcn_AVAR_avar(random_walk, list_of_correlation_intervals); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time,12345);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12346); % Plot for AVAR

%% Example 2: Irregularly Sampled Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
min_time = NaN;
max_time = NaN;
% estimate AVAR
avar_estimated  = fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, ...
    sampling_interval, min_time, max_time); % calculate allan variance of irregularly sampled data
% actual AVAR
avar_calculated = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time,12347);

fcn_AVAR_plotCompareAvar('Property',avar_calculated,'Numerical',avar_estimated,...
                         list_of_correlation_time,12348); % Plot for AVAR
