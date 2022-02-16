%% script_test_fcn_AVAR_irregular2regularWeightedData.m
% This script tests 'fcn_AVAR_irregular2regularWeightedData' on sample data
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

%% Define inputs and parameters
sampling_frequency = 20; % [Hz]
upsampling_factor  = 5;
is_data = [1,2,2,1,1,2]'; % sample data

time    = 0:1/sampling_frequency:0.25; % regularly sampled time at desired frequency
time_up = 0:1/(sampling_frequency*upsampling_factor):0.25; % regularly sampled time at upsampled frequency
indices_of_irregularly_sampled_data = sort(randperm(numel(time_up),numel(time)));

is_time  = time_up(indices_of_irregularly_sampled_data)'; % irregularly sampled time
sampling_interval  = 1/sampling_frequency; % [s]
min_time = time(1);
max_time = time(end);

% Convert irregularly sampled data into weighted regularly sampled data
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(is_data, is_time, ...
    sampling_interval, min_time, max_time);

%% Plots
figure(12345)
clf
hold on
plot(time_up(indices_of_irregularly_sampled_data),is_data,'g.','Markersize',13);
plot(time',data,'r*','Markersize',13);
plot([time; time],[-0.5 2.5],'b','Linewidth',1.2);
grid on
ylabel('Magnitude $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
legend('Irregularly Sampled Data','Regularly Sampled Data',...
    'Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
xlim([-0.005 0.255])
ylim([-1 4])

figure(12346)
clf
subplot(2,1,1)
hold on
plot(time_up(indices_of_irregularly_sampled_data),is_data,'g.','Markersize',13);
plot(time',data,'r*','Markersize',13);
plot([time; time],[-0.5 2.5],'b','Linewidth',1.2);
grid on
ylabel('Magnitude $[Unit]$','Interpreter','latex','FontSize',11)
legend('Irregularly Sampled Data','Regularly Sampled Data',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
xlim([-0.005 0.255])
ylim([-1 4])

subplot(2,1,2)
hold on
plot(time_up(indices_of_irregularly_sampled_data),1,'g.','Markersize',13);
plot(time',weights,'r*','Markersize',13);
plot([time; time],[0 4],'b','Linewidth',1.2);
grid on
ylabel('Weights [No Units]','Interpreter','latex','FontSize',11)
xlabel('Time $[s]$','Interpreter','latex','FontSize',11)
legend('Irregularly Sampled Data','Regularly Sampled Data',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
xlim([-0.005 0.255])
ylim([-0.5 6])
