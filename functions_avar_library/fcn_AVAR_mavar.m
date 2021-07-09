function allan_variance = fcn_AVAR_mavar(data,list_of_correlation_intervals,...
                          varargin)
% fcn_AVAR_mavar
%   This function computes allan variance of regularly sampled 
%   k-dimensional data over correlation interval in 
%   'list_of_correlation_intervals'. It uses normal algorithm.
%
% FORMAT:
%
%   allan_variance = fcn_AVAR_mavar(data,list_of_correlation_intervals)
%
% INPUTS:
%
%   data: A N x k vector of data points.
%   list_of_correlation_intervals: A M x 1 vector containing list of 
%   correlation intervals.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   allan_variance: A M x 1 vector containing allan varaince corresponding 
%   to the correlation intervals.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_mavar.m for a full test suite.
%
% This function was written on 2021_07_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

flag_do_debug = 0; % Flag to plot the results for debugging
flag_check_inputs = 1; % Flag to perform input checking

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
    if 2>nargin || 3<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    fcn_AVAR_checkInputsToFunctions(data,'mavar data');
    fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'avar interval');
end

if 3 == nargin
    fig_num = varargin{1};
    flag_do_debug = 1;
elseif 1 == flag_do_debug
    fig = figure;
    fig_num = fig.Number;
end

%% Calculate k-dimensional Allan Variance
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
number_of_datapoints = size(data,1);
% number of interested correlation intervals
number_of_correlation_intervals = numel(list_of_correlation_intervals);

% initialize variable to store allan variance
allan_variance = nan(number_of_correlation_intervals,1);
for i = 1:number_of_correlation_intervals
    % loop over the list of correlation intervals
    
    correlation_interval = list_of_correlation_intervals(i);
    allan_variance_sum = 0; % initialize Allan Variance sum to zero
    for m = 1:(number_of_datapoints-2*correlation_interval)
        distanceSquared = ...
            sum((mean(data((m+correlation_interval):(m+2*correlation_interval-1),:))-...
            mean(data(m:(m+correlation_interval-1),:))).^2); % square of euclidean distance
        allan_variance_sum = allan_variance_sum+distanceSquared;
    end
    % write Allan Variance to the output
    allan_variance(i) = 0.5*allan_variance_sum/...
                        (number_of_datapoints-2*correlation_interval);
end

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
    figure_title = inputname(1);
    figure_title('_' == figure_title) = ' ';
    figure(fig_num)
    plot(list_of_correlation_intervals,allan_variance)
    grid on
    set(gca,'XScale','log')
    set(gca,'YScale','log')
    ylabel('MAVAR')
    xlabel('Correlation Interval [No Units]')
    title(figure_title)
    
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end