%%%%%%%%%%%%%%%%%%%%% script_compare_AVARandVariance.m %%%%%%%%%%%%%%%%%%%%
%% Purpose:
%   The purpose of the script is to compare variance with Allan variance.
%   It uses white noise, random walk, and flicker noise as examples.
%
% Author: Satya Prasad
% Created: 2022/04/06

%% Prepare the workspace
clear all %#ok<CLALL>
close all
clc

%% Define common inputs
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 2^20+1;
list_of_correlation_intervals = [2; 4; 8];
data_size = 2.^(5:20)'+1;

%% Compare AVAR and VAR plot for White Noise
% generate white noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);

variance_vector = NaN(numel(data_size),1);
avar_vector     = NaN(numel(data_size),numel(list_of_correlation_intervals));
for i = 1:numel(data_size)
    variance_vector(i) = var(white_noise(1:data_size(i)));
    avar_vector(i,:)   = fcn_AVAR_favar(white_noise(1:data_size(i)),...
                                        list_of_correlation_intervals)';
end
figure(12345)
clf
plot(data_size,variance_vector,'Linewidth',1.2);
hold on
for j = 1:numel(list_of_correlation_intervals)
    plot(data_size,avar_vector(:,j),'Linewidth',1.2);
end
grid on
legend('Variance','AVAR, $m=2$','AVAR, $m=4$','AVAR, $m=8$', ...
       'Interpreter','latex','FontSize',13,'Location','best')
ylabel('VAR/AVAR $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Data Size [Number of Samples]','Interpreter','latex','FontSize',13)
title('White Noise','Interpreter','latex','FontSize',13)
set(gca,'XScale','log')
set(gca,'YScale','log')
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Compare AVAR and VAR plot for Random Walk
% generate random walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);

variance_vector = NaN(numel(data_size),1);
avar_vector     = NaN(numel(data_size),numel(list_of_correlation_intervals));
for i = 1:numel(data_size)
    variance_vector(i) = var(random_walk(1:data_size(i)));
    avar_vector(i,:)   = fcn_AVAR_favar(random_walk(1:data_size(i)),...
                                        list_of_correlation_intervals)';
end
figure(12346)
clf
plot(data_size,variance_vector,'Linewidth',1.2);
hold on
for j = 1:numel(list_of_correlation_intervals)
    plot(data_size,avar_vector(:,j),'Linewidth',1.2);
end
grid on
legend('Variance','AVAR, $m=2$','AVAR, $m=4$','AVAR, $m=8$', ...
       'Interpreter','latex','FontSize',13,'Location','best')
ylabel('VAR/AVAR $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Data Size [Number of Samples]','Interpreter','latex','FontSize',13)
title('Random Walk','Interpreter','latex','FontSize',13)
set(gca,'XScale','log')
set(gca,'YScale','log')
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Compare AVAR and VAR plot for Flicker Noise
% generate flicker noise
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]

[~,flicker_noise] = fcn_AVAR_generateFlicker(flicker_noise_coefficient,...
    flicker_frequency,sampling_frequency,number_of_time_steps);

variance_vector = NaN(numel(data_size),1);
avar_vector     = NaN(numel(data_size),numel(list_of_correlation_intervals));
for i = 1:numel(data_size)
    variance_vector(i) = var(flicker_noise(1:data_size(i)));
    avar_vector(i,:)   = fcn_AVAR_favar(flicker_noise(1:data_size(i)),...
                                        list_of_correlation_intervals)';
end
figure(12347)
clf
plot(data_size,variance_vector,'Linewidth',1.2);
hold on
for j = 1:numel(list_of_correlation_intervals)
    plot(data_size,avar_vector(:,j),'Linewidth',1.2);
end
grid on
legend('Variance','AVAR, $m=2$','AVAR, $m=4$','AVAR, $m=8$', ...
       'Interpreter','latex','FontSize',13,'Location','best')
ylabel('VAR/AVAR $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Data Size [Number of Samples]','Interpreter','latex','FontSize',13)
title('Flicker Noise','Interpreter','latex','FontSize',13)
set(gca,'XScale','log')
set(gca,'YScale','log')
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
