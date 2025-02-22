function fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint(...
            change_detection_metric,list_of_change_points,...
            true_change_index,detected_change_index,sampling_interval,...
            metric_legend,metric_label,varargin)
%% Purpose:
%   The purpose of this script is to plot 'change_detection_metric' along 
%   with 'true_change_index' and 'detected_change_index'
% 
% Author:  Satya Prasad
% Created: 2022/01/07

if 8==nargin
    fig_num = varargin{1};
elseif 7==nargin
    fig = figure;
    fig_num = fig.Number;
end

figure(fig_num)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(sampling_interval*(list_of_change_points-1),change_detection_metric,...
    'b','Linewidth',1.2)
xline(sampling_interval*(true_change_index-1),'g','Linewidth',2);
xline(sampling_interval*(detected_change_index-1),'r--','Linewidth',2);
legend(metric_legend,'Actual Change Point','Detected Change Point',...
       'Interpreter','latex','FontSize',13,'Location','best')
set(gca,'Fontsize',13)
ylabel(metric_label,'Interpreter','latex','FontSize',18)
xlabel('Change Point $[s]$','Interpreter','latex','FontSize',18)
xlim([sampling_interval*(list_of_change_points(1)-1), ...
     sampling_interval*(list_of_change_points(end)-1)])
end % NOTE: END function 'fcn_AVAR_plotcdMetricWithTrueAndDetectedChangePoint'