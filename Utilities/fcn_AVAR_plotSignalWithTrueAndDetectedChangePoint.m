function fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint(test_signal,...
            time_vector,true_change_index,detected_change_index,varargin)
%% Purpose:
%   The purpose of this script is to plot 'test_signal' along with
%   'true_change_index' and 'detected_change_index'
% 
% Author:  Satya Prasad
% Created: 2022/01/07

if 5==nargin
    fig_num = varargin{1};
elseif 4==nargin
    fig = figure;
    fig_num = fig.Number;
end

min_value   = min(test_signal);
max_value   = max(test_signal);
range_value = max_value-min_value;
sampling_interval = mean(diff(time_vector));
figure(fig_num)
clf
width = 540; height = 400; right = 100; bottom = 400;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(time_vector,test_signal,'b.','Markersize',3)
xline(sampling_interval*(true_change_index-1),'g','Linewidth',2);
xline(sampling_interval*(detected_change_index-1),'r--','Linewidth',2);
legend('Signal','Actual Change Point','Detected Change Point',...
       'Interpreter','latex','FontSize',13,'Location','best')
set(gca,'Fontsize',13)
ylabel('Amplitude $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
ylim([min_value-range_value max_value+range_value])
xlim([time_vector(1) time_vector(end)])
end % NOTE: END function 'fcn_AVAR_plotSignalWithTrueAndDetectedChangePoint'