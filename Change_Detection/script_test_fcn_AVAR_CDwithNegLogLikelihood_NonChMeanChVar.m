%%%% script_test_fcn_AVAR_CDwithNegativeLogLikelihood_NonChMeanChVar.m %%%%
%% Purpose
%   The purpose of this script is to find change point in a signal with
%   changing variance but constant mean using negative likelihood.
% 
% Author:  Satya Prasad
% Created: 2022/06/09

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Constant mean and changing variance
%% Success: Negative Log-likelihood
%% Define inputs and other parameters
rng('default')
data_length        = 2^14+1;
true_change_index  = 2^13+1;
sampling_frequency = 100;
sampling_interval  = 1/sampling_frequency;

%% Generate a signal with constant mean and changing variance
time_vector          = sampling_interval*(0:data_length-1)';
variance_first_half  = 0.01;
variance_second_half = 0.1;
test_signal  = [normrnd(0,sqrt(variance_first_half),[true_change_index-1,1]);...
                normrnd(0,sqrt(variance_second_half),[data_length-true_change_index+1,1])];

%% Plots to show how a distinct part of the signal belongs to a normal distribution
min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = max_value-min_value;
figure(01)
clf
width = 1250; height = 405; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
hold on
grid on
plot(time_vector(1:true_change_index-1),test_signal(1:true_change_index-1),...
     'b.','Markersize',4)
plot(time_vector(true_change_index:data_length),test_signal(true_change_index:data_length),...
     'Color','#FF8800','LineStyle','none','Marker','.','Markersize',4)
set(gca,'Fontsize',13)
legend('First Half','Latter Half','Interpreter','latex','FontSize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
ylim([min_value-range_value max_value+range_value])
xlim([time_vector(1) time_vector(end)])
title('(a)','Interpreter','latex','FontSize',18)

subplot(1,2,2)
hold on
grid on
pdf_normal  = pdf('Normal',sort(test_signal(1:true_change_index-1)),...
                  0,sqrt(variance_first_half));
pdf_normal2 = pdf('Normal',sort(test_signal(true_change_index:data_length)),...
                  0,sqrt(variance_second_half));
plot(sort(test_signal(1:true_change_index-1)),pdf_normal,'b','LineWidth',1.2)
plot(sort(test_signal(true_change_index:data_length)),pdf_normal2,'Color','#FF8800','LineWidth',1.2)
set(gca,'Fontsize',13)
legend('First Half','Latter Half','Interpreter','latex','FontSize',13)
xlabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
ylabel('Probability Density','Interpreter','latex','FontSize',18)
xlim([min_value max_value])
title('(b)','Interpreter','latex','FontSize',18)

%% Estimate negative log-likelihood
list_of_change_points = (3:1:16000)';
[change_index,vector_NLL] = fcn_AVAR_CDwithNegativeLogLikelihood(...
                            test_signal,list_of_change_points);
% Plot to show negative log-likelihood
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(vector_NLL,...
    list_of_change_points,true_change_index,change_index,sampling_interval,...
    'NLL Curve','Negative Log-likelihood',02)
legend('Location','north')
% Plot to show true and detected change indices
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,change_index,03)
