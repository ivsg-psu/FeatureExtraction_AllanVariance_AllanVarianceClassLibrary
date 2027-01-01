%% script_compare_fcn_AVAR_dFavar_with_fcn_AVAR_favar.m
% This script comares 'fcn_AVAR_dFavar' with 'fcn_AVAR_favar' on a noise signal 
% (Random Walk + White Noise)
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% Intialization
rng('default') % set random seeds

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
%% Define constants and parameters
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]

number_of_time_steps = 65537;
horizon_size         = 32769; % (2^p + 1) form

%% Noise generation: Random Walk + White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % synthesize random walk
white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

%% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

%% Dynamic Allan variance: D-FAVAR
matrix_dfavar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    if i == horizon_size
        clear fcn_AVAR_dFavar;
        data = noise_signal(1:horizon_size);
    else
        data = noise_signal(i-horizon_size:i);
    end
    dfavar = fcn_AVAR_dFavar(data, list_of_correlation_intervals); % calculate allan variance
    matrix_dfavar(i-horizon_size+1,:) = dfavar';
end

%% Dynamic Allan variance: FAVAR
matrix_davar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    data  = noise_signal(i-horizon_size+1:i);
    davar = fcn_AVAR_favar(data, list_of_correlation_intervals); % calculate allan variance
    matrix_davar(i-horizon_size+1,:) = davar';
end

%% Plots
fcn_AVAR_plotCompareDAVAR('D-FAVAR',matrix_dfavar,'FAVAR',matrix_davar,...
    list_of_correlation_time,(horizon_size:number_of_time_steps),12345);

figure(12346)
clf
plot(list_of_correlation_time, mean(abs(matrix_dfavar-matrix_davar)),...
    'b','Linewidth',1.2)
grid on
set(gca,'XScale','log','YScale','log')
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
ylabel('Mean Absolute Error $[Unit^2]$','Interpreter','latex','FontSize',13)
