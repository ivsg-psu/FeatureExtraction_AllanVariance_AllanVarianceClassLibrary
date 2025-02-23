function flag_change_detection = ...
    fcn_AVAR_CDwithChidistribution(metric_one,dof_metric_one,...
    metric_two,dof_metric_two,confidence_coefficient)
%% Purpose:
%   The purpose of this function is to detect change in AVAR using 
%   confidence curves based on Chi-distribution.
% 
% Author:  Satya Prasad
% Created: 2025/02/23

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Calculate lower and upper confidence surfaces using eq.(31)
chi1_squared = icdf('Chisquare',0.5*(1-confidence_coefficient),dof_metric_one);
chi2_squared = icdf('Chisquare',0.5*(1+confidence_coefficient),dof_metric_one);
lb_metric_one = (dof_metric_one.*metric_one)./chi2_squared;
ub_metric_one = (dof_metric_one.*metric_one)./chi1_squared;

% Calculate lower and upper confidence surfaces using eq.(31)
chi1_squared = icdf('Chisquare',0.5*(1-confidence_coefficient),dof_metric_two);
chi2_squared = icdf('Chisquare',0.5*(1+confidence_coefficient),dof_metric_two);
lb_metric_two = (dof_metric_two.*metric_two)./chi2_squared;
ub_metric_two = (dof_metric_two.*metric_two)./chi1_squared;

if any((ub_metric_one<lb_metric_two) | (ub_metric_two<lb_metric_one))
    flag_change_detection = 1;
else
    flag_change_detection = 0;
end
end % NOTE: END function 'fcn_AVAR_CDwithChidistribution'