%%%%%%%% script_test_fcn_AVAR_CDwithAVARSquaredError_NonChRWChVar.m %%%%%%%
%% Purpose
%   The purpose of this script is to demonstrate that change in noise
%   properties of a parent signal can be detected by detecting change in 
%   the mean of Allan variance of childs signals formed from the parent signal.
% 
% Author: Satya Prasad
% Dated: 2022/06/10

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Define constants and parameters
rng('default')
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.4; % [unit/sqrt(s)]
sampling_frequency      = 100; % [Hz]
sampling_interval       = 1/sampling_frequency;

number_of_time_steps = 2^14+2;
flag_case = 1;
if 1==flag_case
    true_change_index    = 2^13+1;
    horizon_length       = 2^10+1;
elseif 2==flag_case
    true_change_index    = 2^13+1;
    horizon_length       = 2^8+1;
elseif 3==flag_case
    true_change_index    = 2^13+2050;
    horizon_length       = 2^10+1;
end
number_of_horizons = floor(number_of_time_steps/horizon_length);

%% Signal generation: White Noise and random walk
time_vector     = sampling_interval*(0:number_of_time_steps-1)';
% White noise
white_noise_one = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                  sampling_frequency,true_change_index-1);
white_noise_two = fcn_AVAR_generateWhiteNoise(4*power_spectral_density,...
                  sampling_frequency,number_of_time_steps-true_change_index+1);
% Random walk
random_walk     = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                  sampling_frequency,number_of_time_steps);
% signal with changing variance
test_signal     = [white_noise_one; white_noise_two]+random_walk;

%% Change detection treating D/AVAR as a multi-dimensional signal of the original
p = floor(log2(horizon_length-1));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals
[avar_change_index,davar,squared_error,list_of_change_points] = ...
    fcn_AVAR_CDwithAVARSquaredError(test_signal,horizon_length);

% Plot signal along with allan variance
fcn_AVAR_plotSignalAndSlidingAVAR(test_signal,time_vector,...
    davar,list_of_correlation_intervals,horizon_length,01,02)

% Plot squared error as a function of change point
fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(squared_error,...
    list_of_change_points,true_change_index,avar_change_index,...
    sampling_interval,'Squared Error Curve','Squared Error $[Unit^2]$',03)

% Plot true change index along with the detected change index
fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,time_vector,...
    true_change_index,avar_change_index,04)

%% Plots for thesis results
default_color_map = jet(256);
jet_map     = default_color_map(1:floor(256/number_of_horizons):256,:);
min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = 0.2*(max_value-min_value);
figure(12345)
clf
width = 1501.8+42.5; height = 400; right = 10; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,3,1)
axis_position = [85/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
for horizon_index = 1:number_of_horizons
    temp_signal = test_signal((horizon_index-1)*horizon_length+1:horizon_index*horizon_length);
    temp_time   = time_vector((horizon_index-1)*horizon_length+1:horizon_index*horizon_length);
    plot(temp_time,temp_signal,'.','color',jet_map(horizon_index,:),'Markersize',4)
end % NOTE: END FOR loop 'number_of_horizons'
if horizon_index*horizon_length<number_of_time_steps
    temp_signal = test_signal(horizon_index*horizon_length+1:end);
    temp_time   = time_vector(horizon_index*horizon_length+1:end);
    plot(temp_time,temp_signal,'.','color',jet_map(horizon_index+1,:),'Markersize',4)
end % NOTE: END IF statement
set(gca,'Position',axis_position,'Fontsize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
ylim([min_value-range_value max_value+range_value])
xlim([time_vector(1) time_vector(end)])

axis_position = [(85+85+415.584)/width, 0.1567, 415.6/width, 0.7683];
subplot(1,3,2)
hold on
grid on
for horizon_index = 1:number_of_horizons
    plot(sampling_interval*list_of_correlation_intervals,...
         davar(horizon_index,:)','color',jet_map(horizon_index,:),'Linewidth',1.2)
end % NOTE: END FOR loop 'number_of_horizons'
set(gca,'Position',axis_position,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
if 1==flag_case
    ylim([1e-2 10^0.5])
elseif 2==flag_case
    ylim([1e-3 10^0.5])
elseif 3==flag_case
    ylim([1e-2 10^0.5])
end % NOTE: END if statement 'flag_case'

axis_position = [(85+2*(85+415.584))/width, 0.1567, 415.6/width, 0.7683];
subplot(1,3,3)
hold on
grid on
plot(sampling_interval*(list_of_change_points-1),squared_error,...
    'b','Linewidth',1.2)
xline(sampling_interval*(true_change_index-1),'g','Linewidth',2);
xline(sampling_interval*(avar_change_index-1),'r--','Linewidth',2);
legend('Squared Error Curve','Actual Change Point','Detected Change Point',...
       'Interpreter','latex','FontSize',13,'Location','best')
set(gca,'Position',axis_position,'Fontsize',13)
ylabel('Squared AVAR Error $[Unit^4]$','Interpreter','latex','FontSize',18)
xlabel('Change Point $[s]$','Interpreter','latex','FontSize',18)
title('(c)','Interpreter','latex','FontSize',18)
xlim([sampling_interval*(list_of_change_points(1)-1), ...
     sampling_interval*(list_of_change_points(end)-1)])

figure(12346)
clf
width = 1086; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
axis_position = [85/width, 0.1567, 415.6/width, 0.7683];
subplot(1,2,1)
hold on
grid on
plot(sampling_interval*(list_of_change_points-1),squared_error,...
    'b','Linewidth',1.2)
xline(sampling_interval*(true_change_index-1),'g','Linewidth',2);
xline(sampling_interval*(avar_change_index-1),'r--','Linewidth',2);
legend('Squared Error Curve','Actual Change Point','Detected Change Point',...
       'Interpreter','latex','FontSize',13,'Location','best')
set(gca,'Position',axis_position,'Fontsize',13)
ylabel('Squared AVAR Error $[Unit^4]$','Interpreter','latex','FontSize',18)
xlabel('Change Point $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
xlim([sampling_interval*(list_of_change_points(1)-1), ...
     sampling_interval*(list_of_change_points(end)-1)])

min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = max_value-min_value;
axis_position = [(85+85+415.584)/width, 0.1567, 415.6/width, 0.7683];
subplot(1,2,2)
hold on
grid on
plot(time_vector,test_signal,'b.','Markersize',4)
xline(sampling_interval*(true_change_index-1),'g','Linewidth',2);
xline(sampling_interval*(avar_change_index-1),'r--','Linewidth',2);
legend('Signal','Actual Change Point','Detected Change Point',...
       'Interpreter','latex','FontSize',13,'Location','best')
set(gca,'Position',axis_position,'Fontsize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
ylim([min_value-range_value max_value+range_value])
xlim([time_vector(1) time_vector(end)])
