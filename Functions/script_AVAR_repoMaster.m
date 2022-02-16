%% Purpose:
% The purpose of the script is to generate plots that are part of the
% introductory presentation '2022_02_16_AVARlibrary.pptx'

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('../Utilities')

%% Generate White Noise
rng('default') % set random seeds
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 1000;

fcn_AVAR_generateWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, 01); % generate white noise

%% Generate Random Walk
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;

fcn_AVAR_generateRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, 02); % generate random walk

%% Generate Rate Random Walk
rng('default') % set random seeds
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency           = 20; % [Hz]
number_of_time_steps         = 1000;

fcn_AVAR_generateRateRandomWalk(rate_random_walk_coefficient, sampling_frequency, ....
    number_of_time_steps, 03); % generate rate random walk

%% Generate Rate Ramp
rng('default') % set random seeds
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 1000;

fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, sampling_frequency, ...
    number_of_time_steps, 04); % generate rate ramp

%% Generate Flicker
rng('default') % set random seeds
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 1000;

fcn_AVAR_generateFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps, 05); % generate flicker noise

%% Plots to demonstrate the process of generating irregularly sampled data
rng('default') % set random seeds
sampling_frequency = 20; % [Hz]
upsampling_factor  = 5;
time    = 0:1/sampling_frequency:0.25;
time_up = 0:1/(sampling_frequency*upsampling_factor):0.25;
indices_of_irregularly_sampled_data = sort(randperm(numel(time_up),numel(time)))';

figure(06)
clf
plot([time; time],[-1 1],'b','Linewidth',1.2)
hold on
plot(time_up,0,'g.','Markersize',13)
grid on
ylabel('Data','Interpreter','latex','FontSize',13)
xlabel('Time [s]','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
set(ax,'ytick',[])
ylim([-1.2 1.2])
xlim([-0.005 0.255])

figure(07)
clf
plot([time; time],[-1 1],'b','Linewidth',1.2)
hold on
plot(time_up,0,'g.','Markersize',13)
plot(time_up(indices_of_irregularly_sampled_data),0,'ro','Markersize',13)
grid on
ylabel('Data','Interpreter','latex','FontSize',13)
xlabel('Time [s]','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
set(ax,'ytick',[])
ylim([-1.2 1.2])
xlim([-0.005 0.255])

%% Generate irregularly sampled White Noise
rng('default') % set random seeds
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 1000;
upsampling_factor      = 25;
ireg_time_vector       = NaN;

fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 08); % generate white noise

%% Generate irregularly sampled Random Walk
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 1000;
upsampling_factor       = 25;
ireg_time_vector        = NaN;

fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, sampling_frequency, ...
    number_of_time_steps, upsampling_factor, ireg_time_vector, 09); % generate random walk

%% Estimate AVAR using Classical algorithm
rng('default') % set random seeds
random_walk_coefficient = 0.025; % random walk coefficient [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 16385;

% Noise generation: Random Walk+White Noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % list of correlation time

% Allan variance: Compare Classical and MATLAB algorithm
custom_avar = fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng Custom Function
matlab_avar = allanvar(noise_signal, list_of_correlation_intervals); % calculate allan variance using Inbuilt Function

% Plots for allan variance
fcn_AVAR_plotCompareAvar2('Custom',custom_avar,'Inbuilt',matlab_avar,...
                          list_of_correlation_time,10); % Plot for AVAR

wn_avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals);
fcn_AVAR_plotAVAR(wn_avar,list_of_correlation_time,11)
rw_avar = fcn_AVAR_avar(random_walk, list_of_correlation_intervals);
fcn_AVAR_plotAVAR(rw_avar,list_of_correlation_time,12)

%% Compare algorithm to estimate AVAR of irregularly sampled data and 
% Classical algorithm to estimate AVAR of regularly sampled data using 
% regularly sampled data
rng('default') % set random seeds
random_walk_coefficient = 0.025; % random walk coefficient [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 16385;

% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

% Allan variance: Compare AVAR of regularly sampled data using both formulations
ireg_avar = fcn_AVAR_avarI(noise_signal, time_vector, ...
    list_of_correlation_time, (1/sampling_frequency), time_vector(1), ...
    time_vector(end)); % calculate allan variance of irregularly sampled data
reg_avar  = fcn_AVAR_avar(noise_signal, list_of_correlation_intervals); % calculate allan variance of regularly sampled data

% Plots for allan variance
fcn_AVAR_plotCompareAvar2('AVAR-I',ireg_avar,'AVAR',reg_avar,...
                         list_of_correlation_time,13); % Plot for AVAR

%% Calculate AVAR of white noise using Power Spectral Density
rng('default') % set random seeds
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 16385;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
% estimate AVAR
avar_estimated  = fcn_AVAR_avar(white_noise, list_of_correlation_intervals);
% actual AVAR
avar_calculated = fcn_AVAR_avarWhiteNoise(power_spectral_density, list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,14); % Plot for AVAR

%% Calculate AVAR of random walk using Random Walk Coefficient
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 16385;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate random walk
% estimate AVAR
avar_estimated = fcn_AVAR_avar(random_walk, list_of_correlation_intervals); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,15); % Plot for AVAR

%% Calculate AVAR of rate ramp using Rate Ramp Noise Coefficient
rng('default') % set random seeds
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 16385;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

[~, rate_ramp] = fcn_AVAR_generateRateRamp(rate_ramp_noise_coefficient, ...
    sampling_frequency, number_of_time_steps); % generate rate ramp
% estimate AVAR
avar_estimated  = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % Normal
% actual AVAR
avar_calculated = fcn_AVAR_avarRateRamp(rate_ramp_noise_coefficient, ...
    list_of_correlation_time);

fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,16); % Plot for AVAR

%% Calculate AVAR of sinusoid using Sinusoid Amplitude and Frequency
% Sinusoid
amplitude = 1; % [Unit]
sine_freq = 10; % [Hz]
angular_freq = 2*pi*sine_freq; % [rad/s]
sampling_frequency = 10*sine_freq; % [Hz]
number_of_time_steps = 2^20+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

% Signal generation
time_vector = ((0:number_of_time_steps-1)')/sampling_frequency;
sample_sinusoid = amplitude*sin(angular_freq*time_vector);
sample_sinusoid = sample_sinusoid(1:2^p+1);

% Estimate AVAR
avar_estimated  = fcn_AVAR_favar(sample_sinusoid,list_of_correlation_intervals); % estimate AVAR
avar_calculated = fcn_AVAR_avarSinusoid(amplitude,angular_freq,list_of_correlation_time); % actual AVAR

% Plots
fcn_AVAR_plotCompareAvar('Calculated',avar_calculated,'Estimated',avar_estimated,...
                         list_of_correlation_time,17); % Plot for AVAR

%% Convergence of estimated AVAR to calculated AVAR
% Affect of data length on Allan variance
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]

% Correlation Interval is '256'
correlation_interval = 256;
estimated_avar_vec = [];
for p = 9:2:19
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
        sampling_frequency, number_of_time_steps); % generate white noise
    % estimate allan variance using data
    estimated_avar     = fcn_AVAR_avar(White_Noise,correlation_interval);
    estimated_avar_vec = [estimated_avar_vec, estimated_avar];
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  correlation_interval/sampling_frequency);
figure(18)
clf
subplot(2,1,1)
hold on
plot((2.^(9:2:19)+1)./correlation_interval,estimated_avar_vec,'r','Linewidth',1.2)
yline(calculated_avar,'b','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',11)
title('$m = 256$','Interpreter','latex','FontSize',13)
legend('Estimated AVAR','Calculated AVAR',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
ylim([1e-5 1e-3])

% Correlation Interval is '1024'
correlation_interval = 1024;
estimated_avar_vec = [];
for p = 11:2:21
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
        sampling_frequency, number_of_time_steps); % generate white noise
    % estimate allan variance using data
    estimated_avar      = fcn_AVAR_avar(White_Noise,correlation_interval);
    estimated_avar_vec = [estimated_avar_vec, estimated_avar];
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  correlation_interval/sampling_frequency);
subplot(2,1,2)
hold on
plot((2.^(11:2:21)+1)./correlation_interval,estimated_avar_vec,'r','Linewidth',1.2)
yline(calculated_avar,'b','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',11)
title('$m = 1024$','Interpreter','latex','FontSize',13)
xlabel('Ratio of Samples ','Interpreter','latex','FontSize',11)
legend('Estimated AVAR','Calculated AVAR',...
    'Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;
ylim([1e-5 1e-3])

%% Plot to check the affect of upsampling factor on AVAR of irregularly 
% sampled white noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
sampling_interval      = 1/sampling_frequency;
number_of_time_steps   = 2^11+1;
min_time               = 0.0;
max_time               = sampling_interval*(number_of_time_steps-1);
matrix_color           = [0 1 0; 0 0 1; 0 1 1];
list_of_upsampling_factors = [10, 50, 100];

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

figure(19)
clf
hold all
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % set random seeds
    ireg_time_vector = NaN;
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

%% Plot to check the affect of upsampling factor on AVAR of irregularly 
% sampled random walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^11+1;
min_time                = 0.0;
max_time                = sampling_interval*(number_of_time_steps-1);
matrix_color            = [0 1 0; 0 0 1; 0 1 1];
list_of_upsampling_factors = [10, 50, 100];

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % list of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency;

figure(20)
clf
hold all
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % set random seeds
    ireg_time_vector = NaN;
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

%% Estimate Power Spectral Density of White Noise
rng('default') % set random seeds
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 20000;

% Noise generation: White Noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps); % generate white noise

% Allan variance: White Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(white_noise, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: White Noise
est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(avar, ...
                             list_of_correlation_time); % estimate noise coefficient

fprintf('White noise is generated using a noise coefficient of %d\n', power_spectral_density)
fprintf('Estimated noise coefficient is %d\n', est_power_spectral_density);

%% Estimate Random Walk Coefficient of Random Walk
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 20000;

% Noise generation: Random Walk
[~, rate_of_random_walk] = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps); % generate random walk

% Allan variance: Rate of Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_of_random_walk, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Random Walk
est_random_walk_coefficient = fcn_AVAR_characterizeRandomWalk(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Random Walk is generated using a noise coefficient of %d\n', random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_random_walk_coefficient);

%% Estimate Rate Random Walk Coefficient of Rate Random Walk
rng('default') % set random seeds
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency           = 20; % [Hz]
number_of_time_steps         = 20000;

% Noise generation: Rate Random Walk
[~, rate_random_walk] = fcn_AVAR_generateRateRandomWalk(...
    rate_random_walk_coefficient, sampling_frequency, number_of_time_steps); % generate rate random walk

% Allan variance: Rate Random Walk
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_random_walk, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Rate Random Walk
end_index = 10;
est_rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(avar(1:end_index), ...
    list_of_correlation_time(1:end_index)); % estimate noise coefficient

fprintf('Rate Random Walk is generated using a noise coefficient of %d\n', rate_random_walk_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_random_walk_coefficient);

%% Estimate Rate Ramp Coefficient of Rate Ramp
rng('default') % set random seeds
rate_ramp_noise_coefficient = 1e-08; % [unit/s^2]
sampling_frequency          = 20; % [Hz]
number_of_time_steps        = 20000;

% Noise generation: Rate Ramp
[~, rate_ramp] = fcn_AVAR_generateRateRamp(...
    rate_ramp_noise_coefficient, sampling_frequency, ...
    number_of_time_steps); % generate rate ramp

% Allan variance: Rate Ramp
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_ramp, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Rate Ramp
est_rate_ramp_noise_coefficient = fcn_AVAR_characterizeRateRamp(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Rate Ramp is generated using a noise coefficient of %d\n', rate_ramp_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_rate_ramp_noise_coefficient);

%% Estimate Flicker Noise Coefficient of Flicker Noise
rng('default') % set random seeds
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency         = 0.01; % [Hz]
sampling_frequency        = 20; % [Hz]
number_of_time_steps      = 20000;

% Noise generation: Flicker
[~, flicker_noise] = fcn_AVAR_generateFlicker(...
    flicker_noise_coefficient, flicker_frequency, sampling_frequency, ...
    number_of_time_steps); % generate flicker

% Allan variance: Flicker
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(flicker_noise, list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Flicker
est_flicker_noise_coefficient = fcn_AVAR_characterizeFlicker(avar, ...
    list_of_correlation_time); % estimate noise coefficient

fprintf('Flicker noise is generated using a noise coefficient of %d\n', flicker_noise_coefficient)
fprintf('Estimated noise coefficient is %d\n', est_flicker_noise_coefficient);

%% Estimate AVAR using FAVAR algorithm
rng('default') % set random seeds
random_walk_coefficient = 0.025; % random walk coefficient [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 16385;

% Noise generation: Random Walk+White Noise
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

% Plots for allan variance
fcn_AVAR_plotCompareAvar2('FAVAR',favar,'AVAR',avar,list_of_correlation_time,21); % Plot for AVAR

%% Plots to show conversion of irregularly sampled data to weighted regularly sampled data
sampling_frequency = 20; % [Hz]
upsampling_factor  = 5;
time    = 0:1/sampling_frequency:0.25;
time_up = 0:1/(sampling_frequency*upsampling_factor):0.25;
indices_of_irregularly_sampled_data = sort(randperm(numel(time_up),numel(time)))';
is_data = [1,2,2,1,1,2]';
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(is_data, ...
    time_up(indices_of_irregularly_sampled_data)', 1/sampling_frequency, ...
    time(1), time(end));

figure(22)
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

figure(23)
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

%% Estimate AVAR of irregularly sampled data using algorithm
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
upsampling_factor       = 25;
ireg_time_vector        = NaN;
number_of_time_steps    = 32769;

% Noise generation: Random Walk+White Noise
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1))';

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
ireg_white_noise = fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-1))'; % list of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % list of correlation time

% Allan variance: Compare AVAR-I with FAVAR-I
min_time = time_vector(1);
max_time = time_vector(end);
ireg_avar = fcn_AVAR_avarI(ireg_noise_signal, ireg_time_vector, ...
    list_of_correlation_time, sampling_interval, min_time, max_time); % calculate allan variance using normal algorithm

% Data preprocessing into intervals and calculation of weights and average
[input_data, input_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_noise_signal, ...
    ireg_time_vector, sampling_interval, min_time, max_time);
ireg_favar = fcn_AVAR_favarI(input_data, input_weights, ...
    list_of_correlation_intervals); % calculate allan variance of irregularly sampled data using FAVAR

% Plots for noise, allan variance
fcn_AVAR_plotCompareAvar2('FAVAR-I',ireg_favar,'AVAR-I',ireg_avar,...
    list_of_correlation_time,24); % Plot for AVAR

%% Confidence curves and Noise Characterization
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
confidence_coefficient  = 0.95;
number_of_time_steps    = 16385;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% White Noise
rng('default') % set random seeds
% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
              sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
noise_type  = 'wn';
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
    calculated_avar,list_of_correlation_time,25)

% Random Walk
rng('default') % set random seeds
% generate random walk
[random_walk, rate_of_random_walk] = fcn_AVAR_generateRandomWalk(...
    random_walk_coefficient, sampling_frequency, number_of_time_steps);
% estimate allan variance and confidence bounds
noise_type = 'rw';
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
    calculated_avar,list_of_correlation_time,26)

%% Optimal interval
rng('default') % set random seeds
power_spectral_density   = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient  = 0.03; % [unit/sqrt(s)]
sampling_frequency       = 20; % [Hz]
number_of_time_steps     = 16385;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% Noise generation: Random Walk+White Noise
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
calculated_avar_rw = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
    list_of_correlation_time);
% calculate allan variance using FAVAR
reg_favar = fcn_AVAR_favar(noise_signal, list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
optimal_interval = fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar, ...
                   list_of_correlation_intervals);

fcn_AVAR_plotNoiseSignal(noise_signal,time_vector,27);
fcn_AVAR_plotAVAR(calculated_avar_wn+calculated_avar_rw,list_of_correlation_time,28);

% Estimate moving average of the data
mat_moving_average = NaN(numel(noise_signal),numel(list_of_correlation_intervals));
mean_square_error = NaN(size(list_of_correlation_intervals));
for i = 1:numel(list_of_correlation_intervals)
    window_length  = list_of_correlation_intervals(i);
    moving_average = fcn_AVAR_movingAverage(noise_signal, window_length);
    mat_moving_average(:,i) = moving_average;
    mean_square_error(i) = mean((moving_average-random_walk).^2);
    
    if optimal_interval == list_of_correlation_intervals(i)
        mag_lb = min(noise_signal);
        mag_ub = max(noise_signal);
        mag_range = mag_ub-mag_lb;
        
        figure(290)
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
figure(291)
clf
plot(time_vector,mat_moving_average(:,2),'b')
hold on
plot(time_vector,mat_moving_average(:,6),'r','Linewidth',1.2)
plot(time_vector,mat_moving_average(:,10),'g','Linewidth',1.2)
grid on
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
legend('m = 4','m = 64 (Optimal)','m = 1024','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(30)
clf
hold on
plot(list_of_correlation_intervals,mean_square_error,'b','Linewidth',1.2)
xline(optimal_interval,'r','Linewidth',1.2);
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Mean Square Error $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',13)
legend('MSE', 'Optimal Interval','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

figure(31)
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

%% Dynamic allan variance
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
number_of_time_steps    = 65537;
horizon_size            = 32769; % (2^p + 1) form

time_vector = (0:number_of_time_steps-1)'/sampling_frequency;
% Noise generation: Random Walk + White Noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient, ....
    sampling_frequency, number_of_time_steps); % generate random walk
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % generate white noise
noise_signal = random_walk+white_noise; % random walk plus white noise

% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-2))'; % A vector of correlation intervals
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

% Dynamic Allan variance: D-FAVAR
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

% Plots
fcn_AVAR_plotNoiseSignal(noise_signal,time_vector,32);
fcn_AVAR_plotDAVAR(matrix_dfavar,list_of_correlation_time,...
    (horizon_size:number_of_time_steps),33);

%% Dynamica allan variance of irregularly sampled data
rng('default') % set random seeds
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
sampling_interval       = 1/sampling_frequency;
upsampling_factor       = 25;
ireg_time_vector        = NaN;
number_of_time_steps    = 32769;
horizon_size            = 16385;

% Noise generation: Random Walk
time_vector = (1/sampling_frequency)*(0:(number_of_time_steps-1));

[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate random walk
ireg_white_noise = fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, ...
    upsampling_factor, ireg_time_vector); % generate white noise
ireg_noise_signal = ireg_random_walk+ireg_white_noise; % random walk plus white noise (irregularly sampled)

% Calculation of possible correlation intervals
p = floor(log2(horizon_size));
list_of_correlation_intervals = 2.^(1:(p-1))'; % A vector of correlation interval(s)
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time(s)

% Data Preprocessing into Intervals
min_time = time_vector(1);
max_time = time_vector(end);
[input_data, input_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_noise_signal, ...
    ireg_time_vector, sampling_interval, min_time, max_time);

% Dynamic Allan variance of irregularly sampled data
matrix_dfavar = zeros(number_of_time_steps-horizon_size+1, numel(list_of_correlation_intervals));
for i = horizon_size:number_of_time_steps
    if i == horizon_size
        clear fcn_AVAR_dFavarI;
        data    = input_data(1:horizon_size);
        weights = input_weights(1:horizon_size);
    else
        data    = input_data(i-horizon_size:i);
        weights = input_weights(i-horizon_size:i);
    end
    
    % D-FAVAR-I
    dfavar = fcn_AVAR_dFavarI(data, weights, list_of_correlation_intervals); % calculate allan variance
    matrix_dfavar(i-horizon_size+1,:) = dfavar';
end

% Plots
fcn_AVAR_plotDAVAR(matrix_dfavar,list_of_correlation_time,...
    (horizon_size:number_of_time_steps),34);