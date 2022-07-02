%%%%%%%%% script_test_fcn_AVAR_CDwithSquaredError_ChMeanNonChVar.m %%%%%%%%
%% Purpose
%   The purpose of this script is to find change point in a signal with 
%   non-zero variance using Squared Error.
% 
% Author:  Satya Prasad
% Created: 2022/06/08

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies')
addpath('../Utilities')

%% Squared Error: Changing mean and constant non-zero variance
%% Success case
%% Define input and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with changing mean and constant non-zero variance
time_vector       = sampling_interval*(0:data_length-1)';
mean_first_half   = 0;
mean_second_half  = 1;
variance_complete = 0.01;
test_signal       = [mean_first_half*ones(true_change_index-1,1);...
                     mean_second_half*ones(data_length-true_change_index+1,1)]+...
                    normrnd(0,sqrt(variance_complete),[data_length,1]);

% Plot the signal with true change index
fcn_AVAR_plotSignalWithTrueChangePoint(test_signal,time_vector,...
    true_change_index,01)

%% Plot to show how the choice of change point affects the mean
vector_of_change_points = 2.^[10, 12, 13]+2;
jet_map = jet(numel(vector_of_change_points)+1);
figure(02)
clf
min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = max_value-min_value;
width = 540; height = 400; right = 100; bottom = 400;
set(gcf, 'position', [right, bottom, width, height])
plot(time_vector,test_signal,'b.','Markersize',3)
hold on
for i = 1:numel(vector_of_change_points)
    change_point_MA = fcn_AVAR_estimateMeanWRTChangePoint(test_signal,...
                      vector_of_change_points(i));
    plot(time_vector,change_point_MA,'color',jet_map(i+1,:),'Linewidth',2)
end
grid on
legend('Raw data','change point = 10.25s','change point = 40.97s',...
       'change point = 81.93s','NumColumns',2,'Interpreter','latex',...
       'Location','best','FontSize',12)
set(gca,'Fontsize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
ylim([min_value-0.1*range_value max_value+0.1*range_value])
xlim([time_vector(1) time_vector(end)])

%% Estimate change point by minimizing the squared error
list_of_change_points = (3:10:numel(test_signal))';
[change_index,squared_error] = fcn_AVAR_CDwithSquaredError(...
                               test_signal,list_of_change_points);
% Plot squared error as a function of change point
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(squared_error,...
    list_of_change_points,true_change_index,change_index,sampling_interval,...
    'Squared Error Curve','Squared Error $[Unit^2]$',03)

% Plot to show true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,04)
