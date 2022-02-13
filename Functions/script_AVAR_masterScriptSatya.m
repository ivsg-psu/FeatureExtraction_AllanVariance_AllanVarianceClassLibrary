%% Script to plot AVAR related results in Satya's thesis/papers
% 
% This script was written on 2022_02_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Regularly Sampled White Noise
rng('default') % Intialization
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 1000;

fcn_AVAR_generateWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, 01); % generate white noise

%% Regularly Sampled Random Walk
rng('default') % Intialization
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, 02); % generate random walk

%% Irregularly Sampled White Noise
rng('default') % Intialization
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 1000;
upsampling_factor      = 25;
ireg_time_vector       = NaN;

fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 03); % generate white noise

%% Irregularly Sampled Random Walk
rng('default') % Intialization
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
upsampling_factor       = 25;
ireg_time_vector        = NaN;

fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 04); % generate random walk

%% Plots to demonstrate the process of generating irregularly sampled data
x    = 0:1/20:0.25;
x_up = 0:1/(20*5):0.25;
indices_of_irregularly_sampled_data = sort(randperm(numel(x_up),numel(x)))';

figure(041)
clf
plot([x; x],[-1 1],'b','Linewidth',1.2)
hold on
plot(x_up,0,'g.','Markersize',13)
grid on
ylabel('Data','Interpreter','latex','FontSize',13)
xlabel('Time [s]','Interpreter','latex','FontSize',13)
% legend('Desired Frequency','Upsampled Frequency','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
set(ax,'ytick',[])
ylim([-1.2 1.2])
xlim([-0.005 0.255])

figure(042)
clf
h1 = plot([x; x],[-1 1],'b','Linewidth',1.2);
hold on
h2 = plot(x_up,0,'g.','Markersize',13);
h3 = plot(x_up(indices_of_irregularly_sampled_data),0,'ro','Markersize',13);
grid on
ylabel('Data','Interpreter','latex','FontSize',13)
xlabel('Time [s]','Interpreter','latex','FontSize',13)
% legend([h1,h2(1),h3(1)],...
%     'Desired Frequency','Upsampled Frequency','Output Frequency',...
%     'Interpreter','latex','FontSize',13,'NumColumns',2)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
set(ax,'ytick',[])
ylim([-1.2 1.2])
xlim([-0.005 0.255])

%% Plots to check the affect of umsampling factor on AVAR of irregularly 
% sampled white noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
sampling_interval      = 1/sampling_frequency;
ireg_time_vector       = NaN;

number_of_time_steps = 2^11+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
min_time = 0.0;
max_time = sampling_interval*(number_of_time_steps-1);

matrix_color = [0 1 0; 0 0 1; 0 1 1; 1 0 1];
list_of_upsampling_factors = [10, 50, 100];
figure(043)
clf
hold all
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % Intialization
    [noise_signal, ireg_time_vector] = ...
        fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
        sampling_frequency, number_of_time_steps, ...
        upsampling_factor, ireg_time_vector); % generate white noise
    
    % estimate allan variance using data
    [data, weights] = ...
        fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
        ireg_time_vector, 1/sampling_frequency, min_time, max_time);
    estimated_avar = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
    
    plot(list_of_correlation_time,estimated_avar,'Color',matrix_color(i,:),...
        'Linewidth',1.2)
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  list_of_correlation_time);

plot(list_of_correlation_time,calculated_avar,'r','Linewidth',1.2)
legend('US = 10','US = 50','US = 100','Calculated',...
    'Interpreter','latex','FontSize',13,'NumColumns',2)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Plots to check the affect of umsampling factor on AVAR of irregularly 
% sampled random walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
ireg_time_vector        = NaN;

number_of_time_steps = 2^11+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;
min_time = 0.0;
max_time = sampling_interval*(number_of_time_steps-1);

list_of_upsampling_factors = [10, 50, 100];
figure(044)
clf
hold all
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % Intialization
    [noise_signal, ireg_time_vector] = ...
        fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
        sampling_frequency, number_of_time_steps, upsampling_factor, ...
        ireg_time_vector); % generate random walk
    
    % estimate allan variance using data
    [data, weights] = ...
        fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
        ireg_time_vector, 1/sampling_frequency, min_time, max_time);
    estimated_avar = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
    
    plot(list_of_correlation_time,estimated_avar,'Color',matrix_color(i,:),...
        'Linewidth',1.2)
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
                  list_of_correlation_time);

plot(list_of_correlation_time,calculated_avar,'r','Linewidth',1.2)
legend('US = 10','US = 50','US = 100','Calculated',...
    'Interpreter','latex','FontSize',13,'NumColumns',2)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Allan Variance of Regularly Sampled Data
sampling_frequency = 20; % [Hz]
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

%%% White Noise
rng('default') % Intialization
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]

White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
% estimate allan variance using data
estimated_avar  = fcn_AVAR_avar(White_Noise, list_of_correlation_intervals);
fcn_AVAR_plotAVAR(estimated_avar, list_of_correlation_time, 05)

%%% Random Walk
rng('default') % Intialization
random_walk_coefficient = 0.025; % [unit/sqrt(s)]

Random_Walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
% estimate allan variance using data
estimated_avar  = fcn_AVAR_avar(Random_Walk, list_of_correlation_intervals);
fcn_AVAR_plotAVAR(estimated_avar, list_of_correlation_time, 06)

%% Affect of data length on Allan variance
sampling_frequency = 20; % [Hz]

%%% White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
estimated_avar_vec = [];
for number_of_time_steps = 5:200:5000
    rng('default') % Intialization
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
        sampling_frequency, number_of_time_steps); % generate white noise
    % estimate allan variance using data
    estimated_avar      = fcn_AVAR_avar(White_Noise, 2);
    estimated_avar_vec = [estimated_avar_vec, estimated_avar];
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  2/sampling_frequency);
figure(07)
clf
subplot(2,1,1)
hold on
plot(5:200:5000,estimated_avar_vec,'r','Linewidth',1.2)
yline(calculated_avar,'b','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',11)
title('$m = 2$','Interpreter','latex','FontSize',13)
% xlabel('Datalength ','Interpreter','latex','FontSize',11)
legend('Estimated AVAR','Calculated AVAR',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
xlim([2 10000])
ylim([1e-2 1e-1])

estimated_avar_vec = [];
for number_of_time_steps = 65:200:10000
    rng('default') % Intialization
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
        sampling_frequency, number_of_time_steps); % generate white noise
    % estimate allan variance using data
    estimated_avar      = fcn_AVAR_avar(White_Noise, 32);
    estimated_avar_vec = [estimated_avar_vec, estimated_avar];
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  32/sampling_frequency);
subplot(2,1,2)
hold on
plot(65:200:10000,estimated_avar_vec,'r','Linewidth',1.2)
yline(calculated_avar,'b','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',11)
title('$m = 32$','Interpreter','latex','FontSize',13)
xlabel('Datalength ','Interpreter','latex','FontSize',11)
legend('Estimated AVAR','Calculated AVAR',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
xlim([2 10000])
ylim([1e-3 1e-2])

%% Confidence Bounds and Noise Characterization
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals

%%% White Noise
rng('default') % set random seeds
power_spectral_density   = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency       = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
confidence_coefficient  = 0.95;
noise_type              = 'wn';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(white_noise, ...
    list_of_correlation_intervals, confidence_coefficient, noise_type);
% estimate noise coefficient
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(estimated_avar, ...
                             list_of_correlation_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(est_power_spectral_density, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvarWithBounds('Estimated AVAR',estimated_avar,...
    lower_confidence_curve,upper_confidence_curve,'Calculated AVAR',...
    calculated_avar,list_of_correlation_time,08)

%%% Random Walk
rng('default') % set random seeds
random_walk_coefficient  = 0.025; % [unit/sqrt(s)]
sampling_frequency       = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% generate random walk
[random_walk, rate_of_random_walk] = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
confidence_coefficient  = 0.95;
noise_type              = 'rw';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(random_walk, ...
    list_of_correlation_intervals, confidence_coefficient, noise_type);

% estimate noise coefficient
avar = fcn_AVAR_avar(rate_of_random_walk, list_of_correlation_intervals);
est_random_walk_coefficient = fcn_AVAR_characterizeRandomWalk(avar, ...
                              list_of_correlation_time);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient, ...
                  list_of_correlation_time);
fcn_AVAR_plotCompareAvarWithBounds('Estimated AVAR',estimated_avar,...
    lower_confidence_curve,upper_confidence_curve,'Calculated AVAR',...
    calculated_avar,list_of_correlation_time,09)

%% Generate AVAR curve for combined randomwalk and white noise
number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals

%%% White Noise
rng('default') % set random seeds
power_spectral_density   = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient  = 0.03; % [unit/sqrt(s)]
sampling_frequency       = 20; % [Hz]
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

time_vector = (0:number_of_time_steps-1)'/sampling_frequency;
% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps);
% generate random walk
random_walk = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps);
noise_signal = white_noise+random_walk;

% calculate allan variance using formula
calculated_avar_wn = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
    list_of_correlation_time);
% calculate allan variance using formula
calculated_avar_rw = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotAVAR(calculated_avar_wn+calculated_avar_rw,list_of_correlation_time,10);
fcn_AVAR_plotNoiseSignal(noise_signal,time_vector,11);

%%% Average the data
mean_square_error = NaN(size(list_of_correlation_intervals));
for i = 1:numel(list_of_correlation_intervals)
    moving_average = NaN(size(random_walk));
    for j = 1:list_of_correlation_intervals(i):size(random_walk,1)
        if j+list_of_correlation_intervals(i)-1 <= size(random_walk,1)
            moving_average(j:j+list_of_correlation_intervals(i)-1) = ...
                mean(noise_signal(j:j+list_of_correlation_intervals(i)-1));
        else
            moving_average(j:end) = mean(noise_signal(j:end));
        end
    end
    mean_square_error(i) = mean((moving_average-random_walk).^2);
    
    if 64 == list_of_correlation_intervals(i)
        mag_lb = min(noise_signal);
        mag_ub = max(noise_signal);
        mag_range = mag_ub-mag_lb;

        figure(111)
        clf
        plot(time_vector,noise_signal,'b.')
        hold on
        plot(time_vector,random_walk,'g','Linewidth',1.2)
        plot(time_vector,moving_average,'r--','Linewidth',1.6)
        grid on
        ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',13)
        xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
        legend('Raw Data','True','Estimate','Interpreter','latex','FontSize',13)
        % Get handle to current axes.
        ax = gca;
        % Set x and y font sizes.
        ax.XAxis.FontSize = 13;
        ax.YAxis.FontSize = 13;
        xlim([time_vector(1) time_vector(end)])
        ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    end
end
figure(12)
clf
hold on
plot(list_of_correlation_intervals/sampling_frequency,mean_square_error,'b','Linewidth',1.2)
xline(optimal_interval/sampling_frequency,'r','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Mean Square Error $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
legend('MSE', 'Optimal Interval','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Optimal interval
rng('default') % set random seeds
% Define constants and parameters
random_walk_coefficient = 0.03; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]

number_of_time_steps = 16385;
% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals

% Noise generation: Random Walk+White Noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
reg_noise_signal  = random_walk+white_noise; % random walk plus white noise (regularly sampled)

% Allan Variance: FAVAR
reg_favar = fcn_AVAR_favar(reg_noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
optimal_interval = fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals);
figure(13)
clf
hold on
plot(list_of_correlation_intervals/sampling_frequency,reg_favar,'b','Linewidth',1.2)
xline(optimal_interval/sampling_frequency,'r','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
legend('AVAR Curve', 'Optimal Interval','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

%% Fast Allan Variance of Regularly Sampled Data
rng('default') % set random seeds

random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 2^12+1;

% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
noise_signal = noise_signal(number_of_time_steps-2^p:number_of_time_steps);
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_AVAR_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
avar  = fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance using AVAR algorithm

fcn_AVAR_plotCompareAvar2('FAVAR', favar, 'AVAR', avar, ...
                          list_of_correlation_time, 14)

%% Fast Allan Variance of Irregularly Sampled Data
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = NaN;

number_of_time_steps = 2^12+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

% generate noise signal
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_random_walk = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
noise_signal = ireg_white_noise+ireg_random_walk;

% convert irregularly sampled data into weighted regularly sampled data
min_time = 0;
max_time = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(noise_signal, ...
    ireg_time_vector, 1/sampling_frequency, min_time, max_time);

% Allan variance: Compare FAVAR and Normal algorithm
favar = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
avar  = fcn_AVAR_avarI(noise_signal, ireg_time_vector, list_of_correlation_time, ...
        sampling_interval, min_time, max_time);
fcn_AVAR_plotCompareAvar2('FAVAR-I', favar, 'AVAR-I', avar, ...
                          list_of_correlation_time, 15)
