function [allan_variance,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarEmpiricalConfidenceCurves(data,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,varargin)
%% fcn_AVAR_avarEmpiricalConfidenceCurves
%   This function computes allan variance of regularly sampled data 'data'
%   for all the correlation intervals in 'list_of_correlation_intervals'.
%   It uses a recursive algorithm, inspired from FFT, over simple averages 
%   along correlation intervals. It also calculates variance of AVAR and
%   confidence curves of AVAR.
%
% FORMAT:
%
%   [allan_variance,lower_confidence_curve,upper_confidence_curve] = ...
%   fcn_AVAR_avarEmpiricalConfidenceCurves(data,list_of_correlation_intervals,...
%   confidence_coefficient,noise_type)
%
% INPUTS:
%
%   data: A N x 1 vector of data points.
%   list_of_correlation_intervals: A M x 1 vector containing list of 
%   correlation intervals.
%   confidence_coefficient: A confidence level between 0 and 1 to estimate
%   confidence and detection curves.
%   noise_type:
%              'wn' -> White Noise
%              'rw' -> Random Walk
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   allan_variance: A Mx1 vector containing allan variance corresponding to 
%   the correlation intervals.
%   expected_avar: Expected values of 'allan_variance'.
%   variance_avar: Variance of 'allan_variance'.
%   lower_confidence_curve: Lower bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%   upper_confidence_curve: Upper bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_avarAndConfidenceCurves.m for a full test suite.
%
% This function was written on 2022_02_07 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

flag_do_debug = 0; % Flag to plot the results for debugging
flag_check_inputs = 0; % Flag to perform input checking

st = dbstack; %#ok<*UNRCH>
if flag_do_debug
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end

%% Check input arguments
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _       
%  |_   _|                 | |      
%    | |  _ __  _ __  _   _| |_ ___ 
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |                  
%              |_| 
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_check_inputs
    % Are there the right number of inputs?
    if 4>nargin || 5<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check the input type and domain
    fcn_AVAR_checkInputsToFunctions(data,'avar data');
    fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'avar interval');
    fcn_AVAR_checkInputsToFunctions(confidence_coefficient,'probability');
    fcn_AVAR_checkInputsToFunctions(noise_type,'string');
end

if 5 == nargin
    fig_num = varargin{1};
    flag_do_debug = 1;
elseif 1 == flag_do_debug
    fig = figure;
    fig_num = fig.Number;
end

%% Calculate Allan Variance as well as lower/upper bounds
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% number of data points in the INPUT data
number_of_datapoints = numel(data);
% number of interested correlation intervals
number_of_correlation_intervals = numel(list_of_correlation_intervals);

% initialize variable to store allan variance
allan_variance = nan(number_of_correlation_intervals,1);
for i = 1:number_of_correlation_intervals
    % loop over the list of correlation intervals
    
    correlation_interval = list_of_correlation_intervals(i);
    allan_variance_sum = 0; % initialize Allan Variance sum to zero
    for m = 1:(number_of_datapoints-2*correlation_interval)
        allan_variance_sum = allan_variance_sum+...
            (mean(data((m+correlation_interval):(m+2*correlation_interval-1)))...
            -mean(data(m:(m+correlation_interval-1)))).^2;
    end
    % write Allan Variance to the output
    allan_variance(i) = 0.5*allan_variance_sum/...
                        (number_of_datapoints-2*correlation_interval);
end

if strcmp(noise_type,'wn')
    % calculate degrees of freedom of the estimator using empirical equation
    % (white noise)
    dof_empirical = (3*(number_of_datapoints-1)./(2*list_of_correlation_intervals)-...
                     2*(number_of_datapoints-2)/number_of_datapoints).*...
                    (4*list_of_correlation_intervals.^2)./(4*list_of_correlation_intervals.^2+5);
elseif strcmp(noise_type,'rw')
    % calculate degrees of freedom of the estimator using empirial equation
    % (random walk)
    dof_empirical = ((number_of_datapoints-2)./list_of_correlation_intervals).*...
                    (((number_of_datapoints-1)^2-...
                      3*list_of_correlation_intervals*(number_of_datapoints-1)+...
                      4*list_of_correlation_intervals.^2)/...
                     (number_of_datapoints-3)^2);
end
chi1_squared = icdf('Chisquare',0.5*(1-confidence_coefficient),dof_empirical);
chi2_squared = icdf('Chisquare',0.5*(1+confidence_coefficient),dof_empirical);

% calculate lower and upper confidence surfaces using eq.(31)
lower_confidence_curve = (dof_empirical.*allan_variance)./chi2_squared;
upper_confidence_curve = (dof_empirical.*allan_variance)./chi1_squared;

%% Any debugging?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _                 
%  |  __ \     | |                
%  | |  | | ___| |__  _   _  __ _ 
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/ 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_debug
    figure(fig_num)
    plot(list_of_correlation_intervals,allan_variance,'r','Linewidth',1.2)
    hold on
    plot(list_of_correlation_intervals,lower_confidence_curve,'g--','Linewidth',1.2)
    plot(list_of_correlation_intervals,upper_confidence_curve,'g-.','Linewidth',1.2)
    grid on
    set(gca,'XScale','log')
    set(gca,'YScale','log')
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
    xlabel('Correlation Interval [No Units]','Interpreter','latex','FontSize',13)
    legend('Estimated AVAR','Lower Bound','Upper Bound')
    
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end