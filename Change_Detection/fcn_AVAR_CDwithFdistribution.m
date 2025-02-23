function flag_change_detection = ...
    fcn_AVAR_CDwithFdistribution(metric_one,dof_metric_one,...
    metric_two,dof_metric_two,confidence_coefficient)
%% Purpose:
%   The purpose of this function is to detect change in AVAR using 
%   confidence curves based on F-distribution.
% 
% Author:  Satya Prasad
% Created: 2025/02/23

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ratio of metrics
ratio_of_metric    = metric_one./metric_two;
% Lower bound on ratio of metrics
% lb_ratio_of_metric = finv(0.5*(1-confidence_coefficient),dof_metric_one,dof_metric_two).*ratio_of_metric;
lb_ratio_of_metric = ratio_of_metric./finv(0.5*(1+confidence_coefficient),dof_metric_one,dof_metric_two);
% Upper bound on ratio of metrics
ub_ratio_of_metric = finv(0.5*(1+confidence_coefficient),dof_metric_two,dof_metric_one).*ratio_of_metric;

if any((1<lb_ratio_of_metric) | (1>ub_ratio_of_metric))
    flag_change_detection = 1;
else
    flag_change_detection = 0;
end
end % NOTE: END function 'fcn_AVAR_CDwithFdistribution'