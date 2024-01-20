%%%%%%%%%%%%%%%%% script_AVAR_demoCDusingChiDistribution.m %%%%%%%%%%%%%%%%
%% Purpose:
%   The purpose of this script is to demonstrate Change Detection using
%   Chi-distribution confidence bounds
%
% Author:  Satya Prasad (szm888@pasu.edu)
% Created: 2024/01/18

%% Prepare the workspace
clear all %#ok<CLALL>
close all
clc

%% Define inputs and other parameters
rng('default')
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
random_walk_coefficient = 0.4; % [unit/sqrt(s)]
sampling_frequency      = 100; % [Hz]
sampling_interval       = 1/sampling_frequency;

number_of_time_steps          = 2^19+1;
list_of_correlation_intervals = 2.^(0:16)';
confidence_coefficient = 0.95;

%% Case-I: No change
white_noise_one = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);
white_noise_two = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);
random_walk_one = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
random_walk_two = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
test_signal_one = white_noise_one+random_walk_one;
test_signal_two = white_noise_two+random_walk_two;
[avar_one,avar_lb_one,avar_ub_one] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_one,...
    list_of_correlation_intervals,confidence_coefficient,'rw');
[avar_two,avar_lb_two,avar_ub_two] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_two,...
    list_of_correlation_intervals,confidence_coefficient,'rw');

%%% Plot the results
figure(01)
clf
width = 1501.8+12.5; height = 448; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
subplot(2,3,1)
axis_position = [85/width, 390/height, 415.6/width, 50/height];
hold on
grid on
tempIndices = ~((avar_ub_one<avar_lb_two) | (avar_ub_two<avar_lb_one));
tempVAR = list_of_correlation_intervals;
tempVAR(tempIndices)  = 1;
tempVAR(~tempIndices) = NaN;
plot(list_of_correlation_intervals,tempVAR,'Color',[0.4660 0.6740 0.1880],'Linewidth',2.4)
set(gca,'Position',axis_position,'yticklabel',[],'xtick',[1e0 1e2 1e4],'xticklabel',[],...
    'XScale','log','FontSize',13)

subplot(2,3,4)
axis_position = [85/width, 70.515/height, 415.6/width, 307.32/height];
hold on
grid on
plot(list_of_correlation_intervals,avar_one,'r','Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_one,'r--','Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_one,'r-.','Linewidth',1)
plot(list_of_correlation_intervals,avar_two,'Color',[0.4660 0.6740 0.1880],'Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_two,'--','Color',[0.4660 0.6740 0.1880],'Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_two,'-.','Color',[0.4660 0.6740 0.1880],'Linewidth',1)
legend_cell = cell(6,1);
legend_cell{1} = 'I';
legend_cell{2} = ['I: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{3} = ['I: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend_cell{4} = 'II';
legend_cell{5} = ['II: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{6} = ['II: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend(legend_cell,'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'xtick',[1e0 1e2 1e4],'XScale','log',...
    'YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','Fontsize',18)
xlabel('Correlation Interval $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
ax1 = gca;
title('(a)','Interpreter','latex','FontSize',18)

%% Case-II: White noise is changing
white_noise_one = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);
white_noise_two = fcn_AVAR_generateWhiteNoise(4*power_spectral_density,...
    sampling_frequency,number_of_time_steps);
random_walk_one = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
random_walk_two = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
test_signal_one = white_noise_one+random_walk_one;
test_signal_two = white_noise_two+random_walk_two;
[avar_one,avar_lb_one,avar_ub_one] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_one,...
    list_of_correlation_intervals,confidence_coefficient,'rw');
[avar_two,avar_lb_two,avar_ub_two] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_two,...
    list_of_correlation_intervals,confidence_coefficient,'rw');

%%% Plot the results
subplot(2,3,2)
axis_position = [(85+75+415.584)/width, 390/height, 415.6/width, 50/height];
hold on
grid on
tempIndices = ~((avar_ub_one<avar_lb_two) | (avar_ub_two<avar_lb_one));
tempVAR = list_of_correlation_intervals;
tempVAR(tempIndices)  = 1;
tempVAR(~tempIndices) = NaN;
plot(list_of_correlation_intervals,tempVAR,'b','Linewidth',2.4)
set(gca,'Position',axis_position,'yticklabel',[],'xtick',[1e0 1e2 1e4],'xticklabel',[],...
    'XScale','log','xLim',ax1.XLim,'FontSize',13)

subplot(2,3,5)
axis_position = [(85+75+415.584)/width, 70.515/height, 415.6/width, 307.32/height];
hold on
grid on
plot(list_of_correlation_intervals,avar_one,'r','Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_one,'r--','Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_one,'r-.','Linewidth',1)
plot(list_of_correlation_intervals,avar_two,'b','Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_two,'b--','Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_two,'b-.','Linewidth',1)
legend_cell = cell(6,1);
legend_cell{1} = 'I';
legend_cell{2} = ['I: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{3} = ['I: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend_cell{4} = 'III';
legend_cell{5} = ['III: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{6} = ['III: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend(legend_cell,'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'xtick',[1e0 1e2 1e4],'XScale','log',...
    'YScale','log','FontSize',13)
xlabel('Correlation Interval $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
title('(b)','Interpreter','latex','FontSize',18)

%% Case-III: Random walk is changing
%%% Signal generation: White Noise and random walk
white_noise_one = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);
white_noise_two = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps);
random_walk_one = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
random_walk_two = fcn_AVAR_generateRandomWalk(1.5*random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
test_signal_one = white_noise_one+random_walk_one;
test_signal_two = white_noise_two+random_walk_two;
[avar_one,avar_lb_one,avar_ub_one] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_one,...
    list_of_correlation_intervals,confidence_coefficient,'rw');
[avar_two,avar_lb_two,avar_ub_two] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(test_signal_two,...
    list_of_correlation_intervals,confidence_coefficient,'rw');

%%% Plot the results
subplot(2,3,3)
axis_position = [(85+2*(75+415.584))/width, 390/height, 415.6/width, 50/height];
tempIndices = ~((avar_ub_one<avar_lb_two) | (avar_ub_two<avar_lb_one));
tempVAR = list_of_correlation_intervals;
tempVAR(tempIndices)  = 1;
tempVAR(~tempIndices) = NaN;
plot(list_of_correlation_intervals,tempVAR,'Color',[0.4940 0.1840 0.5560],'Linewidth',2.4)
hold on
grid on
set(gca,'Position',axis_position,'yticklabel',[],'xtick',[1e0 1e2 1e4],'xticklabel',[],...
    'XScale','log','xLim',ax1.XLim,'FontSize',13)

subplot(2,3,6)
axis_position = [(85+2*(75+415.584))/width, 70.515/height, 415.6/width, 307.32/height];
hold on
grid on
plot(list_of_correlation_intervals,avar_one,'r','Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_one,'r--','Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_one,'r-.','Linewidth',1)
plot(list_of_correlation_intervals,avar_two,'Color',[0.4940 0.1840 0.5560],'Linewidth',1.2)
plot(list_of_correlation_intervals,avar_lb_two,'--','Color',[0.4940 0.1840 0.5560],'Linewidth',1)
plot(list_of_correlation_intervals,avar_ub_two,'-.','Color',[0.4940 0.1840 0.5560],'Linewidth',1)
legend_cell = cell(6,1);
legend_cell{1} = 'I';
legend_cell{2} = ['I: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{3} = ['I: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend_cell{4} = 'IV';
legend_cell{5} = ['IV: ' num2str(100*confidence_coefficient) '$\%$ LB'];
legend_cell{6} = ['IV: ' num2str(100*confidence_coefficient) '$\%$ UB'];
legend(legend_cell,'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Position',axis_position,'xtick',[1e0 1e2 1e4],'XScale','log',...
    'YScale','log','FontSize',13)
xlabel('Correlation Interval $[Number \: of \: Samples]$','Interpreter','latex','FontSize',18)
title('(c)','Interpreter','latex','FontSize',18)
