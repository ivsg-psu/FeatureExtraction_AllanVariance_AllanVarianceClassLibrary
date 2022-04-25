%% Purpose:
%   The purpose of this script is to tune compare real noise with generated
%   noise.
%
% Author:  Satya Prasad (szm888@psu.edu)
% Created: 2022/04/06

%% Prepare the workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('./Datafiles')
addpath('./Functions')

%% Load data
load('P1moment_2019-05-17_ar.mat');

%% Define inputs and tuning parameters
time_constant   = 2.048;
diffusion_coeff = 3.22;
drift_coeff     = 16/time_constant;
sampling_frequency   = 500; % [Hz]
number_of_time_steps = size(P1moment.fl,1);

%% Generate Mean-Reverting Random Walk
time_vector = (0:number_of_time_steps-1)'/sampling_frequency;
mean_reverting_rw = ...
    fcn_AVAR_generateMeanRevertingRW(time_constant,diffusion_coeff,...
    drift_coeff,sampling_frequency,number_of_time_steps); % generate mean-reverting random walk

p = floor(log2(size(P1moment.fl,1)-1));
list_of_correlation_intervals = 2.^(1:p-2)';
real_aligning_moment_avar = fcn_AVAR_favar(P1moment.fl(1:2^p+1),...
                                      list_of_correlation_intervals);
generated_aligning_moment_avar = fcn_AVAR_favar(mean_reverting_rw(1:2^p+1),...
                                      list_of_correlation_intervals);

%% Plot real and simulated noise
figure(11)
clf
plot(time_vector,P1moment.fl,'b')
hold on
plot(time_vector,mean_reverting_rw,'r')
grid on
legend('Sample','Generated','Location','best','Interpreter','latex','FontSize',13)
ylabel('Signal $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

fcn_AVAR_plotCompareAvar('Sample',real_aligning_moment_avar,'Generated',...
    generated_aligning_moment_avar,list_of_correlation_intervals/sampling_frequency,12)
