function fcn_AVAR_plotSignalAndSlidingAVAR(test_signal,time_vector,...
            davar,list_of_correlation_intervals,horizon_length,varargin)
% Purpose:
%   The purpose of this script is to plot 'test_signal' and davar of
%   'test_signal'
% 
% Author:  Satya Prasad
% Created: 2022/07/02

if 7==nargin
    fig_num1 = varargin{1};
    fig_num2 = varargin{2};
elseif 6==nargin
    fig_num1 = varargin{1};
    fig = figure;
    fig_num2 = fig.Number;
elseif 5==nargin
    fig = figure;
    fig_num1 = fig.Number;
    fig = figure;
    fig_num2 = fig.Number;
end

number_of_time_steps = numel(test_signal);
number_of_horizons   = floor(number_of_time_steps/horizon_length);
sampling_interval    = mean(diff(time_vector));

default_color_map = jet(256);
jet_map     = default_color_map(1:floor(256/(number_of_horizons+1)):256,:);
min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = 0.2*(max_value-min_value);
% Plot the signal
figure(fig_num1)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
for horizon_index = 1:number_of_horizons
    temp_signal = test_signal((horizon_index-1)*horizon_length+1:horizon_index*horizon_length);
    temp_time   = time_vector((horizon_index-1)*horizon_length+1:horizon_index*horizon_length);
    plot(temp_time,temp_signal,'.','color',jet_map(horizon_index,:),'Markersize',3)
end
if horizon_index*horizon_length<number_of_time_steps
    temp_signal = test_signal(horizon_index*horizon_length+1:end);
    temp_time   = time_vector(horizon_index*horizon_length+1:end);
    plot(temp_time,temp_signal,'.','color',jet_map(horizon_index+1,:),'Markersize',3)
end
grid on
set(gca,'Fontsize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
ylim([min_value-range_value max_value+range_value])
xlim([time_vector(1) time_vector(end)])

% Plot siding AVAR
figure(fig_num2)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
for horizon_index = 1:number_of_horizons
    plot(sampling_interval*list_of_correlation_intervals,...
         davar(horizon_index,:)','color',jet_map(horizon_index,:),'Linewidth',1.2)
end
grid on
set(gca,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
end