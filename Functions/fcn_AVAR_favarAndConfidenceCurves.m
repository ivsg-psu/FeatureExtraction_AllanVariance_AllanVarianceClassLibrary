function [allan_variance,expected_avar,variance_avar,...
    lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_favarAndConfidenceCurves(data,list_of_correlation_intervals,...
    confidence_coefficient,varargin)
%% fcn_AVAR_favarAndConfidenceCurves
%   This function computes allan variance of regularly sampled data 'data'
%   for all the correlation intervals in 'list_of_correlation_intervals'.
%   It uses a recursive algorithm, inspired from FFT, over simple averages 
%   along correlation intervals. It also calculates variance of AVAR and
%   confidence curves of AVAR.
%
% FORMAT:
%
%   [allan_variance,expected_avar,variance_avar,...
%   lower_confidence_curve,upper_confidence_curve] = ...
%   fcn_AVAR_favarAndConfidenceCurves(data,list_of_correlation_intervals,...
%   confidence_coefficient)
%
% INPUTS:
%
%   data: A Nx1 vector of data points. N should be of form 2^p+1 (p >= 2).
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals. Each interval must be of the form 2^p (p >= 1).
%   confidence_coefficient: A confidence level between 0 and 1 to estimate
%   confidence and detection curves.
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
%       script_test_fcn_AVAR_favarAndConfidenceCurves.m for a full test suite.
%
% This function was written on 2021_05_25 by Satya Prasad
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
    if 3>nargin || 4<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check the input type and domain
    fcn_AVAR_checkInputsToFunctions(data,'favar data');
    fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'favar interval');
    fcn_AVAR_checkInputsToFunctions(confidence_coefficient,'probability');
end

if 4 == nargin
    fig_num = varargin{1};
    flag_do_debug = 1;
elseif 1 == flag_do_debug
    fig = figure;
    fig_num = fig.Number;
end

%% Calculate Allan Variance using FAVAR as well as different bounds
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
% number of correlation intervals
number_of_correlation_intervals = numel(list_of_correlation_intervals);

% intialize vector of means with the data
vector_of_means = data(1:number_of_datapoints-1);
% length of vector_of_means
length_of_vector_of_means = numel(vector_of_means);

% initialize vector to store expected values
vector_expected_values = nan(number_of_datapoints-1,1);
% calculate the expected values
for i = 1:number_of_datapoints-1
    product_of_data = data(1:number_of_datapoints-i).*data(i:number_of_datapoints-1);
    vector_expected_values(i) = mean(product_of_data);
end

% initialize variable(s) to store
allan_variance = nan(number_of_correlation_intervals,1); % allan variance
expected_avar  = nan(number_of_correlation_intervals,1); % expected allan variance
variance_avar  = nan(number_of_correlation_intervals,1); % variance of allan variance
for i = 1:number_of_correlation_intervals
    % loop over the list of correlation_intervals
    
    correlation_interval = list_of_correlation_intervals(i); % correlation_interval
    
    % Recurring step
    vector_of_means = 0.5*(vector_of_means(1:(length_of_vector_of_means-correlation_interval/2))+...
                           vector_of_means((1+correlation_interval/2):length_of_vector_of_means));
    length_of_vector_of_means = numel(vector_of_means); % length of vector_of_means
    
    vector_of_means_front = vector_of_means((1+correlation_interval):length_of_vector_of_means);
    vector_of_means_back  = vector_of_means(1:(length_of_vector_of_means-correlation_interval));
    
    allan_variance_sum = sum((vector_of_means_front-vector_of_means_back).^2);
    
    % calculate allan variance using eq.(17)
    allan_variance(i) = 0.5*allan_variance_sum/(number_of_datapoints-2*correlation_interval);
    
    % calculate variance of AVAR using eq.(21) and the expected value is
    % derived
    for j = 0:(number_of_datapoints-2*correlation_interval-1)
        % four vectors to find different combinations of expected values
        vector_1 = 0:correlation_interval-1;
        vector_2 = j:j+correlation_interval-1;
        vector_3 = correlation_interval:2*correlation_interval-1;
        vector_4 = j+correlation_interval:j+2*correlation_interval-1;
        % a temporary variable to store the desired indices of expected
        % values
        temp = abs(vector_1.*ones(correlation_interval,1)-...
                   vector_2'.*ones(1,correlation_interval));
        sum_of_expectations = 2*sum(vector_expected_values(temp(:)+1));
        
        temp = abs(vector_3.*ones(correlation_interval,1)-...
                   vector_2'.*ones(1,correlation_interval));
        sum_of_expectations = sum_of_expectations - ...
                                sum(vector_expected_values(temp(:)+1));
        
        temp = abs(vector_1.*ones(correlation_interval,1)-....
                   vector_4'.*ones(1,correlation_interval));
        sum_of_expectations = sum_of_expectations - ...
                                sum(vector_expected_values(temp(:)+1));
        
        R_delta = sum_of_expectations/(correlation_interval^2);
        if 0==j
            expected_avar(i) = 0.5*R_delta;
            variance_avar(i) = 0.5*(number_of_datapoints-2*correlation_interval)*(R_delta^2);
        else
            variance_avar(i) = variance_avar(i) + ...
                               (number_of_datapoints-2*correlation_interval-j)*(R_delta^2);
        end
    end
    variance_avar(i) = variance_avar(i)/((number_of_datapoints-2*correlation_interval)^2);
    
end % END: For loop over correlation_intervals
% calculate degrees of freedom of the estimator using eq.(34)
degrees_of_freedom = 2*(expected_avar.^2)./variance_avar;

chi1_squared = icdf('Chisquare',0.5*(1-confidence_coefficient),degrees_of_freedom);
chi2_squared = icdf('Chisquare',0.5*(1+confidence_coefficient),degrees_of_freedom);

% calculate lower and upper confidence surfaces using eq.(31)
lower_confidence_curve = (degrees_of_freedom.*allan_variance)./chi2_squared;
upper_confidence_curve = (degrees_of_freedom.*allan_variance)./chi1_squared;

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
    plot(list_of_correlation_intervals,allan_variance,'k')
    hold on
    plot(list_of_correlation_intervals,lower_confidence_curve,'b')
    plot(list_of_correlation_intervals,upper_confidence_curve,'r')
    grid on
    set(gca,'XScale','log')
    set(gca,'YScale','log')
    ylabel('Allan Variance')
    xlabel('Correlation Interval')
    legend('Estimate','Lower Bound','Upper Bound')
    title('AVAR and Confidence Curves')
    
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end