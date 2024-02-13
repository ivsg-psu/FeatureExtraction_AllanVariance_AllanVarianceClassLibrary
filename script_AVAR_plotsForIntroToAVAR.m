%%%%%%%%%%%%%%%%%%%% script_AVAR_plotsForIntroToAVAR.m %%%%%%%%%%%%%%%%%%%%
%% Purpose:
%   The purpose of the script is to generate plots for chapter in Satya's
%   thesis 'Introduction to Allan Variance'.
% 
% Author:  Satya Prasad
% Created: 2022/05/16

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependencies
addpath('./Functions')
addpath('./Utilities')

%% Generate regularly sampled White Noise
rng('default') % set random seeds
power_spectral_density = 0.0004; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
number_of_time_steps   = 1001;

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps); % White noise
time_vector = sampling_interval*(0:number_of_time_steps-1)';

mag_lb    = min(white_noise);
mag_ub    = max(white_noise);
mag_range = mag_ub-mag_lb;
figure(01)
clf
width = 1056.2+25; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
axis_position = [75/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(time_vector,white_noise,'b.','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

subplot(1,2,2)
axis_position = [(75+100+415.584)/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(time_vector,white_noise,'b*','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9011)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,white_noise,'b.','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9012)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,white_noise,'b*','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

%% Generate regularly sampled Random Walk
rng('default') % set random seeds
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 1001;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps); % Random walk
time_vector = sampling_interval*(0:number_of_time_steps-1)';

mag_lb    = min(random_walk);
mag_ub    = max(random_walk);
mag_range = mag_ub-mag_lb;
figure(02)
clf
width = 1056.2+25; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
axis_position = [75/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(time_vector,random_walk,'b')
set(gca,'Position',axis_position,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

subplot(1,2,2)
axis_position = [(75+100+415.584)/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(time_vector,random_walk,'b*','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9021)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,random_walk,'b')
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9022)
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,random_walk,'b*','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

%% Process of generating irregularly sampled data
rng('default') % set random seeds
sampling_frequency = 50; % [Hz]
sampling_interval  = 1/sampling_frequency;
upsampling_factor  = 5;
time    = 0:sampling_interval:0.14;
time_up = 0:sampling_interval/upsampling_factor:0.14;
indices_of_irregularly_sampled_data = sort(randperm(numel(time_up),numel(time)))';

figure(03)
clf
width = 1056.2+25; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
axis_position = [75/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot([time; time],[-0.75 0.75],'b','Linewidth',1.2)
plot(time_up,0,'g.','Markersize',13)
set(gca,'Position',axis_position,'ytick',[],'FontSize',13)
ylabel('Data','Interpreter','latex','FontSize',18)
xlabel('Time [s]','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
ylim([-1.2 1.2])
xlim([-0.25*sampling_interval 0.14+0.25*sampling_interval])

subplot(1,2,2)
axis_position = [(75+100+415.584)/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
h1 = plot([time; time],[-0.75 0.75],'b','Linewidth',1.2);
h2 = plot(time_up,0,'g.','Markersize',13);
h3 = plot(time_up(indices_of_irregularly_sampled_data),0,'mo','Markersize',8);
set(gca,'Position',axis_position,'ytick',[],'FontSize',13)
legend([h1(1),h2(1),h3(1)],...
       'Desired Frequency','Upsampled Frequency','Output Frequency',...
       'Interpreter','latex','FontSize',13,'NumColumns',2)
xlabel('Time [s]','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
ylim([-1.2 1.2])
xlim([-0.25*sampling_interval 0.14+0.25*sampling_interval])

figure(9031)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot([time; time],[-0.75 0.75],'b','Linewidth',1.2)
plot(time_up,0,'g.','Markersize',13)
set(gca,'ytick',[],'FontSize',13)
ylabel('Data','Interpreter','latex','FontSize',18)
xlabel('Time [s]','Interpreter','latex','FontSize',18)
ylim([-1.2 1.2])
xlim([-0.25*sampling_interval 0.14+0.25*sampling_interval])

figure(9032)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
h1 = plot([time; time],[-0.75 0.75],'b','Linewidth',1.2);
h2 = plot(time_up,0,'g.','Markersize',13);
h3 = plot(time_up(indices_of_irregularly_sampled_data),0,'mo','Markersize',8);
set(gca,'ytick',[],'FontSize',13)
ylabel('Data','Interpreter','latex','FontSize',18)
xlabel('Time [s]','Interpreter','latex','FontSize',18)
ylim([-1.2 1.2])
xlim([-0.25*sampling_interval 0.14+0.25*sampling_interval])

%% Generate irregularly sampled White Noise
rng('default') % set random seeds
power_spectral_density = 0.0004; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
number_of_time_steps   = 1001;
upsampling_factor      = 25;
ireg_time_vector       = NaN;

[ireg_white_noise,ireg_time_vector] = ...
    fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps,upsampling_factor,ireg_time_vector); % White noise
time_vector = sampling_interval*(0:number_of_time_steps-1)';

mag_lb    = min(ireg_white_noise);
mag_ub    = max(ireg_white_noise);
mag_range = mag_ub-mag_lb;
figure(04)
clf
width = 1056.2+25; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
axis_position = [75/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(ireg_time_vector,ireg_white_noise,'m.','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

subplot(1,2,2)
axis_position = [(75+100+415.584)/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(ireg_time_vector,ireg_white_noise,'m*','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9041)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(ireg_time_vector,ireg_white_noise,'m.','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9042)
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(ireg_time_vector,ireg_white_noise,'m*','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

%% Generate irregularly sampled Random Walk
rng('default') % set random seeds
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 1001;
upsampling_factor       = 25;
ireg_time_vector        = NaN;

[ireg_random_walk,ireg_time_vector] = fcn_AVAR_generateIrregularRandomWalk(...
    random_walk_coefficient,sampling_frequency,number_of_time_steps,...
    upsampling_factor,ireg_time_vector); % Random walk
time_vector = sampling_interval*(0:number_of_time_steps-1)';

mag_lb    = min(ireg_random_walk);
mag_ub    = max(ireg_random_walk);
mag_range = mag_ub-mag_lb;
figure(05)
clf
width = 1056.2+25; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(1,2,1)
axis_position = [75/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(ireg_time_vector,ireg_random_walk,'m')
set(gca,'Position',axis_position,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(a)','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

subplot(1,2,2)
axis_position = [(75+100+415.584)/width, 0.1567, 415.6/width, 0.7683];
hold on
grid on
plot(ireg_time_vector,ireg_random_walk,'m*','Markersize',8)
set(gca,'Position',axis_position,'FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9051)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(ireg_time_vector,ireg_random_walk,'m')
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([time_vector(1) time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(9052)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(ireg_time_vector,ireg_random_walk,'m*','Markersize',8)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([10-0.25*sampling_interval 10+5.25*sampling_interval])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

%% Variance vs AVAR of white noise and random walk
rng('default') % set random seeds
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
number_of_time_steps    = 2^20+1;

% Calculation of possible intervals
p = floor(log2(number_of_time_steps-1));
list_of_intervals = 2.^(1:p)'+1; % list of intervals

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps); % White noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps); % Random walk

variance_vector = NaN(p,2);
for i = 1:p
    variance_vector(i,1) = var(white_noise(1:2^i+1));
    variance_vector(i,2) = var(random_walk(1:2^i+1));
end

avar_wn_vector  = NaN(p-3,4);
avar_rw_vector  = NaN(p-3,4);
for i = 4:p
    avar_wn_vector(i-3,:) = fcn_AVAR_favar(white_noise(1:2^i+1),[1;2;4;8])';
    avar_rw_vector(i-3,:) = fcn_AVAR_favar(random_walk(1:2^i+1),[1;2;4;8])';
end

figure(06)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_intervals,variance_vector(:,1),'b','Linewidth',1.2)
yline(power_spectral_density*sampling_frequency,'m--','Linewidth',1.2);
legend('Estimated','Calculated','Location','best','Interpreter','latex','FontSize',13)
set(gca,'XScale','log','Fontsize',13)
ylabel('Standard Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Data Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
xlim([1 number_of_time_steps]);
ylim([0.01 0.09]);

figure(07)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_intervals,variance_vector(:,2),'b','Linewidth',1.2)
plot(list_of_intervals,...
     list_of_intervals*(random_walk_coefficient^2)/sampling_frequency,'m--','Linewidth',1.2)
legend('Estimated','Calculated','Location','best','Interpreter','latex','FontSize',13)
set(gca,'XScale','log','YScale','log','Fontsize',13)
ylabel('Standard Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Data Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
xlim([1 number_of_time_steps]);
ylim([10^-6.5 1e2]);

figure(08)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_intervals(4:end)+1,avar_wn_vector(:,1),'m','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_wn_vector(:,2),'b','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_wn_vector(:,3),'c','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_wn_vector(:,4),'g','Linewidth',1.2)
legend('$m = 1$','$m = 2$','$m = 4$','$m=8$','NumColumns',2,'Interpreter','latex','FontSize',13)
set(gca,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Data Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
xlim([1 number_of_time_steps]);
ylim([1e-3 1e-1]);

figure(09)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_intervals(4:end)+1,avar_rw_vector(:,1),'m','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_rw_vector(:,2),'b','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_rw_vector(:,3),'c','Linewidth',1.2)
plot(list_of_intervals(4:end)+1,avar_rw_vector(:,4),'g','Linewidth',1.2)
legend('$m = 1$','$m = 2$','$m = 4$','$m=8$','NumColumns',2,'Interpreter','latex','FontSize',13)
set(gca,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Data Length $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
xlim([1 number_of_time_steps]);
ylim([1e-6 1e-4]);

%% Estimate AVAR of white noise
rng('default') % set random seeds
power_spectral_density = 0.0004; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
number_of_time_steps   = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps); % White noise
avar_estimated = fcn_AVAR_favar(white_noise,list_of_correlation_intervals);

figure(10)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,avar_estimated,'b','Linewidth',1.2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([1e-8 10^-1.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Estimate AVAR of random walk
rng('default') % set random seeds
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps); % Random walk
avar_estimated = fcn_AVAR_favar(random_walk,list_of_correlation_intervals);

figure(11)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,avar_estimated,'b','Linewidth',1.2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Estimate AVAR of white noise+random walk
rng('default') % set random seeds
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps); % White noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps); % Random walk
avar_estimated = fcn_AVAR_favar(random_walk+white_noise,list_of_correlation_intervals);

figure(12)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,avar_estimated,'b','Linewidth',1.2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([10^-3.5 1e-1])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Affect of upsampling factor on AVAR of irregularly sampled white noise
power_spectral_density = 0.0004; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
number_of_time_steps   = 2^18+1;
min_time               = 0.0;
max_time               = sampling_interval*(number_of_time_steps-1);
matrix_color           = [0 0 1; 0 1 1; 0 1 0];
list_of_upsampling_factors = [10, 50, 100];

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

figure(13)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % set random seeds
    ireg_time_vector = NaN;
    [noise_signal, ireg_time_vector] = ...
        fcn_AVAR_generateIrregularWhiteNoise(power_spectral_density,...
        sampling_frequency,number_of_time_steps,upsampling_factor,ireg_time_vector); % White noise
    
    % estimate allan variance using data
    [data, weights] = ...
        fcn_AVAR_irregular2regularWeightedData(noise_signal,...
        ireg_time_vector,sampling_interval,min_time,max_time);
    estimated_avar = fcn_AVAR_favarI(data,weights,list_of_correlation_intervals);
    
    plot(list_of_correlation_time,estimated_avar,'Color',matrix_color(i,:),...
         'Linewidth',1.2)
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density,...
                  list_of_correlation_time);

plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('$US = 10$','$US = 50$','$US = 100$','Calculated',...
       'Interpreter','latex','FontSize',13,'NumColumns',2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([1e-7 1e1])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Affect of upsampling factor on AVAR of irregularly sampled random walk
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;
min_time                = 0.0;
max_time                = sampling_interval*(number_of_time_steps-1);
matrix_color            = [0 0 1; 0 1 1; 0 1 0];
list_of_upsampling_factors = [10, 50, 100];

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

figure(14)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
for i = 1:numel(list_of_upsampling_factors)
    upsampling_factor = list_of_upsampling_factors(i);
    rng('default') % set random seeds
    ireg_time_vector = NaN;
    [~, ireg_time_vector,noise_signal] = ...
        fcn_AVAR_generateIrregularRandomWalk(random_walk_coefficient,...
        sampling_frequency,number_of_time_steps,upsampling_factor,ireg_time_vector); % Random walk
    
    % estimate allan variance using data
    [data, weights] = ...
        fcn_AVAR_irregular2regularWeightedData(noise_signal,...
        ireg_time_vector,sampling_interval,min_time,max_time);
    estimated_avar = fcn_AVAR_favarI(data,weights,list_of_correlation_intervals);
    
    plot(list_of_correlation_time,estimated_avar,'Color',matrix_color(i,:),...
         'Linewidth',1.2)
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient,...
                  list_of_correlation_time);

plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('$US = 10$','$US = 50$','$US = 100$','Calculated','Location','northwest',...
       'Interpreter','latex','FontSize',13,'NumColumns',2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Demonstrate convergence of estimated AVAR to calculated AVAR (White Noise)
power_spectral_density = 0.0004; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
confidence_coefficient = 0.95;

% Correlation Interval is '256'
list_of_correlation_intervals = 2.^(0:8)';
correlation_interval = list_of_correlation_intervals(end);
estimated_avar_vec = [];
for p = 9:2:21
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                  sampling_frequency,number_of_time_steps); % White noise
    % estimate allan variance using data
    [estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
        fcn_AVAR_avarEmpiricalConfidenceCurves(White_Noise,...
        list_of_correlation_intervals,confidence_coefficient,'wn');
    estimated_avar_vec = [estimated_avar_vec,...
        [estimated_avar(end); lower_confidence_curve(end); upper_confidence_curve(end)]]; %#ok<AGROW>
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density, ...
                  sampling_interval*correlation_interval);
figure(15)
clf
width = 540; height = 600; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(2,1,1)
hold on
grid on
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(1,:),'b','Linewidth',1.2)
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(2,:),'b--','Linewidth',1)
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(3,:),'b-.','Linewidth',1)
yline(calculated_avar,'m','Linewidth',1.2);
set(gca,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',16)
title('$m = 256$','Interpreter','latex','FontSize',18)

% Correlation Interval is '1024'
list_of_correlation_intervals = 2.^(0:10)';
correlation_interval = list_of_correlation_intervals(end);
estimated_avar_vec = [];
for p = 11:2:23
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    White_Noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                  sampling_frequency,number_of_time_steps); % generate white noise
    % estimate allan variance using data
    [estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
        fcn_AVAR_avarEmpiricalConfidenceCurves(White_Noise,...
        list_of_correlation_intervals,confidence_coefficient,'wn');
    estimated_avar_vec = [estimated_avar_vec,...
        [estimated_avar(end); lower_confidence_curve(end); upper_confidence_curve(end)]]; %#ok<AGROW>
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density,...
                  sampling_interval*correlation_interval);
subplot(2,1,2)
hold on
grid on
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(1,:),'b','Linewidth',1.2)
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(2,:),'b--','Linewidth',1)
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(3,:),'b-.','Linewidth',1)
yline(calculated_avar,'m','Linewidth',1.2);
legend('Estimated',[num2str(100*confidence_coefficient) '$\%$ LB'],...
       [num2str(100*confidence_coefficient) '$\%$ UB'],'Calculated',...
       'Interpreter','latex','FontSize',13)
set(gca,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',16)
xlabel('Ratio of Samples','Interpreter','latex','FontSize',18)
title('$m = 1024$','Interpreter','latex','FontSize',18)
ylim([1e-6 1e-1])

%% Demonstrate convergence of estimated AVAR to calculated AVAR (Random Walk)
random_walk_coefficient = 0.02; % PSD of white noise [unit^2 s]
sampling_frequency     = 50; % [Hz]
sampling_interval      = 1/sampling_frequency;
confidence_coefficient = 0.95;

% Correlation Interval is '256'
list_of_correlation_intervals = 2.^(0:8)';
correlation_interval = list_of_correlation_intervals(end);
estimated_avar_vec = [];
for p = 9:2:21
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                  sampling_frequency,number_of_time_steps); % White noise
    % estimate allan variance using data
    [estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
        fcn_AVAR_avarEmpiricalConfidenceCurves(random_walk,...
        list_of_correlation_intervals,confidence_coefficient,'rw');
    estimated_avar_vec = [estimated_avar_vec,...
        [estimated_avar(end); lower_confidence_curve(end); upper_confidence_curve(end)]]; %#ok<AGROW>
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient, ...
                  sampling_interval*correlation_interval);
figure(16)
clf
width = 540; height = 600; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(2,1,1)
hold on
grid on
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(1,:),'b','Linewidth',1.2)
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(2,:),'b--','Linewidth',1)
plot((2.^(9:2:21)+1)./correlation_interval,estimated_avar_vec(3,:),'b-.','Linewidth',1)
yline(calculated_avar,'m','Linewidth',1.2);
set(gca,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',16)
title('$m = 256$','Interpreter','latex','FontSize',18)

% Correlation Interval is '1024'
list_of_correlation_intervals = 2.^(0:10)';
correlation_interval = list_of_correlation_intervals(end);
estimated_avar_vec = [];
for p = 11:2:23
    number_of_time_steps = 2^p+1;
    rng('default') % set random seeds
    random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                  sampling_frequency,number_of_time_steps); % generate white noise
    % estimate allan variance using data
    [estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
        fcn_AVAR_avarEmpiricalConfidenceCurves(random_walk,...
        list_of_correlation_intervals,confidence_coefficient,'rw');
    estimated_avar_vec = [estimated_avar_vec,...
        [estimated_avar(end); lower_confidence_curve(end); upper_confidence_curve(end)]]; %#ok<AGROW>
end
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient,...
                  sampling_interval*correlation_interval);
subplot(2,1,2)
hold on
grid on
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(1,:),'b','Linewidth',1.2)
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(2,:),'b--','Linewidth',1)
plot((2.^(11:2:23)+1)./correlation_interval,estimated_avar_vec(3,:),'b-.','Linewidth',1)
yline(calculated_avar,'m','Linewidth',1.2);
legend('Estimated',[num2str(100*confidence_coefficient) '$\%$ LB'],...
       [num2str(100*confidence_coefficient) '$\%$ UB'],'Calculated',...
       'Interpreter','latex','FontSize',13)
set(gca,'XScale','log','YScale','log','Ytick',[1e-5 1e-3 1e-1],'FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',16)
xlabel('Ratio of Samples','Interpreter','latex','FontSize',18)
title('$m = 1024$','Interpreter','latex','FontSize',18)

%% Demonstrate uncertainty in AVAR estimation
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
confidence_coefficient  = 0.95;
number_of_time_steps    = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals; % A vector of correlation time

% White Noise
rng('default') % set random seeds
% generate white noise
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps);
% estimate allan variance and confidence bounds
noise_type  = 'wn';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(white_noise,...
    list_of_correlation_intervals,confidence_coefficient,noise_type);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density,...
                  list_of_correlation_time);

figure(17)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,estimated_avar,'b','Linewidth',1.2)
plot(list_of_correlation_time,lower_confidence_curve,'b--','Linewidth',1)
plot(list_of_correlation_time,upper_confidence_curve,'b-.','Linewidth',1)
plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('Estimated',[num2str(100*confidence_coefficient) '$\%$ LB'],...
       [num2str(100*confidence_coefficient) '$\%$ UB'],'Calculated',...
       'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([1e-8 10^-1.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

% Random Walk
rng('default') % set random seeds
% generate random walk
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps);
% estimate allan variance and confidence bounds
noise_type = 'rw';
[estimated_avar,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(random_walk,...
    list_of_correlation_intervals,confidence_coefficient,noise_type);
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(random_walk_coefficient,...
                  list_of_correlation_time);

figure(18)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,estimated_avar,'b','Linewidth',1.2)
plot(list_of_correlation_time,lower_confidence_curve,'b--','Linewidth',1)
plot(list_of_correlation_time,upper_confidence_curve,'b-.','Linewidth',1)
plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('Estimated',[num2str(100*confidence_coefficient) '$\%$ LB'],...
       [num2str(100*confidence_coefficient) '$\%$ UB'],'Calculated',...
       'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Demonstrate noise characterization
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals; % A vector of correlation time

% White Noise
rng('default') % set random seeds
white_noise     = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                  sampling_frequency,number_of_time_steps); % White noise
% Estimate allan variance
estimated_avar  = fcn_AVAR_favar(white_noise,list_of_correlation_intervals);
% estimate power spectral density
est_power_spectral_density = fcn_AVAR_characterizeRandomWalk(estimated_avar,...
                             list_of_correlation_time)^2;
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(est_power_spectral_density,...
                  list_of_correlation_time);

figure(19)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,estimated_avar,'b*','Markersize',8)
plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('Estimated','Calculated',...
       'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([1e-8 10^-1.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

% Random Walk
rng('default') % set random seeds
% generate random walk
random_walk     = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                  sampling_frequency,number_of_time_steps);
% estimate allan variance and confidence bounds
estimated_avar  = fcn_AVAR_favar(random_walk,list_of_correlation_intervals);
% estimate random walk coefficient
est_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(estimated_avar(1:end-2),...
                              list_of_correlation_time(1:end-2));
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient,...
                  list_of_correlation_time);

figure(20)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,estimated_avar,'b*','Markersize',8)
plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('Estimated','Calculated',...
       'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

% White Noise + Random Walk
rng('default') % set random seeds
white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
              sampling_frequency,number_of_time_steps); % White noise
random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
              sampling_frequency,number_of_time_steps); % Random walk
% estimate allan variance and confidence bounds
estimated_avar  = fcn_AVAR_favar(random_walk+white_noise,list_of_correlation_intervals);
% estimate power spectral density & random walk coefficient
est_power_spectral_density = fcn_AVAR_characterizeRandomWalk(estimated_avar,...
                             list_of_correlation_time)^2;
est_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(estimated_avar(1:end-2),...
                              list_of_correlation_time(1:end-2));
% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient,list_of_correlation_time) + ...
                  fcn_AVAR_avarWhiteNoise(est_power_spectral_density,list_of_correlation_time);

figure(21)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,estimated_avar,'b*','Markersize',8)
plot(list_of_correlation_time,calculated_avar,'m','Linewidth',1.2)
legend('Estimated','Calculated',...
       'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([10^-3.5 10^-0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Demonstrate the usefulness of DAVAR
rng('default') % set random seeds
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % random walk coefficient [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;

time_vector = sampling_interval*(0:2*number_of_time_steps-1)';
% Noise generation: Random Walk+White Noise
white_noise_first = fcn_AVAR_generateWhiteNoise(2*power_spectral_density,...
                    sampling_frequency,number_of_time_steps); % generate white noise
random_walk_first = fcn_AVAR_generateRandomWalk(6*random_walk_coefficient,....
                    sampling_frequency,number_of_time_steps); % generate random walk
white_noise_later = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                    sampling_frequency,number_of_time_steps); % generate white noise
random_walk_later = fcn_AVAR_generateRandomWalk(random_walk_coefficient,....
                    sampling_frequency,number_of_time_steps)+random_walk_first(end); % generate random walk
noise_signal_first = random_walk_first+white_noise_first; % random walk plus white noise
noise_signal_later = random_walk_later+white_noise_later;
noise_signal       = [noise_signal_first; noise_signal_later];

% Data trimming and Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

% Allan variance: Compare FAVAR and Normal algorithm
favar_first = fcn_AVAR_favar(noise_signal_first,list_of_correlation_intervals);
favar_later = fcn_AVAR_favar(noise_signal_later,list_of_correlation_intervals);
favar_complete = fcn_AVAR_favar(noise_signal(1:end-1),list_of_correlation_intervals);

% Plot the noise signal
mag_lb    = min(noise_signal);
mag_ub    = max(noise_signal);
mag_range = mag_ub-mag_lb;
figure(22)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector(1:number_of_time_steps),noise_signal_first,'b')
plot(time_vector(number_of_time_steps+1:end),noise_signal_later,'g')
set(gca,'Fontsize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([0 time_vector(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

% Plots for allan variance
figure(23)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,favar_first,'b','Linewidth',1.2)
plot(list_of_correlation_time,favar_later,'g','Linewidth',1.2)
plot(list_of_correlation_time,favar_complete,'m','Linewidth',1.2)
legend('First Half','Later Half','Complete','Location','best',...
       'Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

% Dynamic Allan variance: D-FAVAR
matrix_dfavar = zeros(number_of_time_steps+1,numel(list_of_correlation_intervals));
for i = number_of_time_steps:2*number_of_time_steps
    if i == number_of_time_steps
        clear fcn_AVAR_dFavar;
        data = noise_signal(1:number_of_time_steps);
    else
        data = noise_signal(i-number_of_time_steps:i);
    end
    dfavar = fcn_AVAR_dFavar(data,list_of_correlation_intervals); % calculate allan variance
    matrix_dfavar(i-number_of_time_steps+1,:) = dfavar';
end

fcn_AVAR_plotDAVAR(matrix_dfavar,list_of_correlation_time,...
                   (number_of_time_steps-1:2*number_of_time_steps-1)/sampling_frequency,24);

%% Calculated AVAR of white noise and random walk
power_spectral_density  = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.02; % [unit/sqrt(s)]
sampling_frequency      = 50; % [Hz]
sampling_interval       = 1/sampling_frequency;
number_of_time_steps    = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % list of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals;

% calculate allan variance using formula
calculated_avar = fcn_AVAR_avarWhiteNoise(power_spectral_density,list_of_correlation_time)+...
                  fcn_AVAR_avarRandomWalk(random_walk_coefficient,list_of_correlation_time);

figure(25)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,calculated_avar,'b','Linewidth',1.2)
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([10^-3.5 10^-0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

%% Optimal interval
rng('default') % set random seeds
power_spectral_density   = 0.0004; % PSD of white noise [unit^2 s]
random_walk_coefficient  = 0.02; % [unit/sqrt(s)]
sampling_frequency       = 50; % [Hz]
sampling_interval        = 1/sampling_frequency;
number_of_time_steps     = 2^18+1;

% Calculation of possible correlation intervals
p = floor(log2(number_of_time_steps-1));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = sampling_interval*list_of_correlation_intervals; % A vector of correlation time

% Noise generation: Random Walk+White Noise
time_vector  = sampling_interval*(0:number_of_time_steps-1)';
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
               sampling_frequency,number_of_time_steps+list_of_correlation_intervals(end)); % White noise
random_walk  = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
               sampling_frequency,number_of_time_steps+list_of_correlation_intervals(end)); % Random walk
random_walk  = random_walk-random_walk(list_of_correlation_intervals(end)+1);
noise_signal = white_noise+random_walk;

% calculate allan variance using FAVAR
reg_favar = fcn_AVAR_favar(noise_signal(end-number_of_time_steps+1:end),list_of_correlation_intervals); % calculate allan variance uisng FAVAR algorithm
optimal_interval = fcn_AVAR_optimalCorrelationIntervalUsingAVAR(reg_favar,...
                   list_of_correlation_intervals);

% Estimate moving average of the data
mat_moving_average = NaN(number_of_time_steps,p-1);
mean_square_error  = NaN(size(list_of_correlation_intervals));
for i = 1:numel(list_of_correlation_intervals)
    window_length  = list_of_correlation_intervals(i);
    moving_average = filter(ones(1,window_length)/window_length,1,noise_signal);
    moving_average = moving_average(end-number_of_time_steps+1:end);
    mat_moving_average(:,i) = moving_average;
    mean_square_error(i) = mean((moving_average-random_walk(end-number_of_time_steps+1:end)).^2);
    
    if optimal_interval == list_of_correlation_intervals(i)
        mag_lb = min(noise_signal(list_of_correlation_intervals(end)+1:...
                                  list_of_correlation_intervals(end)+65*sampling_frequency+1));
        mag_ub = max(noise_signal(list_of_correlation_intervals(end)+1:...
                                  list_of_correlation_intervals(end)+65*sampling_frequency+1));
        mag_range = mag_ub-mag_lb;
        figure(26)
        clf
        width = 540; height = 400; right = 100; bottom = 100;
        set(gcf, 'position', [right, bottom, width, height])
        hold on
        grid on
        plot(time_vector,noise_signal(end-number_of_time_steps+1:end),'b.')
        plot(time_vector,random_walk(end-number_of_time_steps+1:end),'y','Linewidth',1.2)
        plot(time_vector,moving_average,'r','Linewidth',1.2)
        set(gca,'Fontsize',13)
        legend('Raw Data','True','Estimate','Interpreter','latex','FontSize',13)
        ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
        xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
        xlim([0 65])
        ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    end
end
figure(27)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,mat_moving_average(:,3),'b')
plot(time_vector,random_walk(end-number_of_time_steps+1:end),'y','Linewidth',1.2)
plot(time_vector,mat_moving_average(:,7),'r','Linewidth',1.2)
plot(time_vector,mat_moving_average(:,11),'g','Linewidth',1.2)
set(gca,'Fontsize',13)
legend('$m = 4$','True','$m = 64$ (Optimal)','$m = 1024$','Interpreter','latex','FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([0 65])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

figure(28)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,mean_square_error,'b','Linewidth',1.2)
xline(sampling_interval*optimal_interval,'r','Linewidth',1.2);
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
legend('MSE Curve','Optimal Interval','Interpreter','latex','FontSize',13)
ylabel('Mean Squared Error $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Moving Window $[s]$','Interpreter','latex','FontSize',18)
ylim([10^-3.5 10^-0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Window Length $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)

figure(29)
clf
width = 540; height = 448; right = 100; bottom = 100;
axis_position = [0.1325, 70.515/height, 0.7725, 307.32/height];
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,reg_favar,'b','Linewidth',1.2)
xline(sampling_interval*optimal_interval,'r','Linewidth',1.2);
set(gca,'Position',axis_position,'XScale','log','YScale','log','Fontsize',13)
legend('AVAR Curve','Optimal Interval','Interpreter','latex','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
ylim([10^-3.5 10^-0.5])
ax1 = gca;
axes('Position',axis_position,'XAxisLocation','top',...
     'xLim',ax1.XLim*sampling_frequency,'XScale','log','ytick',[],...
     'Color','none','Fontsize',13,'Box','off');
ax2 = gca;
xlabel(ax2,'Correlation Interval $[Number \: of \: Samples]$',...
       'Interpreter','latex','FontSize',18)
