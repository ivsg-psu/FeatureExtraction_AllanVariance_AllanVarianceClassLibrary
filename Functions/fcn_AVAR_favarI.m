function [allan_variance,total_weights] = fcn_AVAR_favarI(data,weights,...
                                          list_of_correlation_intervals,...
                                          varargin)
%% fcn_AVAR_favarI
%   This function computes allan variance of irregularly sampled data 'data' 
%   for all the correlation intervals in 'list_of_correlation_intervals'.
%   It uses a recursive algorithm, inspired from FFT, over simple averages 
%   along correlation intervals.
%
% FORMAT:
%   allan_variance = fcn_AVAR_favarI(data,weights,list_of_correlation_intervals)
%
% INPUTS:
%   data: A Nx1 vector of data points. It contains weighted average of data
%   in a sampling interval.
%   weights: A Nx1 vector containing weights for the data.
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals. Correlation intervals must be in increasing
%   order and also power of 2.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   allan_variance: A Mx1 vector containing allan varaince corresponding to 
%   the correlation intervals. NaN for an interval so long that no two of
%   them fit in the data.
%   total_weights: A Mx1 vector containing total weights or the
%   denominator in the allan variance calculation.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_favarI.m
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_favarI
%   % * Fixed wrong values when the interval list starts above 2
%   % * Fixed the expected error text, so bad data gives a clear message
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_favarI
%   % * When data is trimmed, the caller's interval list is kept
%   % * An interval too long for the data gives NaN (it gave 0)
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_favarI
%   % * Plotting calls name their figure and axes; the plot is unchanged
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fig_num variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MIN_NARGIN = 3; % The smallest Number of argument inputs to the function
MAX_NARGIN = 4; % The largest Number of argument inputs to the function
flag_max_speed = 0; % The default. This runs code with all error checking
flag_do_debug  = 0; % The default. This runs code with no plotting
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_AVAR_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
    MATLABFLAG_AVAR_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
    if ~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)
        flag_do_debug = str2double(MATLABFLAG_AVAR_FLAG_DO_DEBUG);
        flag_check_inputs = str2double(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS);
    end % NOTE: END IF statment '~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)'
end % NOTE: END IF statment '(nargin==MAX_NARGIN && isequal(varargin{end},-1))'

if 1==flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statment 'flag_do_debug'

%% check input arguments?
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
if (0==flag_max_speed && 1==flag_check_inputs)
    % Are there the right number of inputs?
    narginchk(MIN_NARGIN,MAX_NARGIN);
    
    try
        fcn_AVAR_checkInputsToFunctions(data,'favar dataT');
    catch ME
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers, where N >= 3'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(weights,'favar weightsT');
    catch ME
        assert(strcmp(ME.message,...
            'The weights input must be a N x 1 vector of non-negative numbers, where N >= 5'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'favar interval');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_intervals input must be a M x 1 vector of increasing numbers of form 2^p (p >= 0)'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end % NOTE: END IF statement '(0==flag_max_speed && 1==flag_check_inputs)'

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed && nargin==MAX_NARGIN)
    temp = varargin{end};
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        fig_num = temp;
        flag_do_plots = 1;
    end % NOTE: END IF statement '~isempty(temp)'
end % NOTE: END IF statement '(0==flag_max_speed && nargin==MAX_NARGIN)'

p = min(floor(log2(numel(data)-1)), floor(log2(numel(weights)-1)));
if 2^p+1 ~= numel(data) || 2^p+1 ~= numel(weights)
    data = data(1:2^p+1);
    weights = weights(1:2^p+1);
    warning(['Data and weights are trimmed to their first %.0f points (2^p+1) before estimating AVAR using FAVAR. ' ...
        'Intervals too long for these points give NaN.'], 2^p+1)
end
%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Calculate Allan Variance of irregularly sampled data using FAVAR
% number of data points in the INPUT data
number_of_datapoints = numel(data);
% number of correlation intervals
number_of_correlation_intervals = numel(list_of_correlation_intervals);

% intialize vector of weights with 'weights'
vector_of_weights = weights(1:(number_of_datapoints-1));
vector_of_means   = data(1:(number_of_datapoints-1)); % intialize vector of means with 'data'
length_of_vector_of_means = numel(vector_of_means); % length of vector_of_means
interval_of_means = 1; % number of data points averaged in each element of vector_of_means

% initialize variable to store allan variance
allan_variance = nan(number_of_correlation_intervals,1);
% initialize variable to store total weights
total_weights  = nan(number_of_correlation_intervals,1);
for i = 1:number_of_correlation_intervals % loop over the list of correlation_intervals
    correlation_interval = list_of_correlation_intervals(i); % correlation_interval
    if 2*correlation_interval>=number_of_datapoints
        continue % no two such intervals fit in the data: leave NaN
    end % NOTE: END IF statement '2*correlation_interval>=number_of_datapoints'
    
    % Double the averaging length until it reaches the requested interval.
    % Each pass combines pairs of the previous means, so no length may be
    % skipped, even when the list starts above 2.
    while interval_of_means<correlation_interval
        vector_of_sums    = vector_of_weights(1:(length_of_vector_of_means-interval_of_means)).* ...
                            vector_of_means(1:(length_of_vector_of_means-interval_of_means))+...
                            vector_of_weights((1+interval_of_means):length_of_vector_of_means).* ...
                            vector_of_means((1+interval_of_means):length_of_vector_of_means);
        vector_of_weights = vector_of_weights(1:(length_of_vector_of_means-interval_of_means)) + ...
                            vector_of_weights((1+interval_of_means):length_of_vector_of_means);
        temp_vector_of_weights = vector_of_weights;
        % zeros are replaced with one in the temporary varaible to avoid division by zero
        temp_vector_of_weights(0==vector_of_weights) = 1;
        vector_of_means   = vector_of_sums./temp_vector_of_weights; % Recurring step
        length_of_vector_of_means = numel(vector_of_means); % length of vector_of_means
        interval_of_means = 2*interval_of_means;
    end % NOTE: END WHILE loop 'interval_of_means<correlation_interval'
    
    vector_of_weights_front = vector_of_weights((1+correlation_interval):length_of_vector_of_means);
    vector_of_means_front   = vector_of_means((1+correlation_interval):length_of_vector_of_means);
    vector_of_weights_back  = vector_of_weights(1:(length_of_vector_of_means-correlation_interval));
    vector_of_means_back    = vector_of_means(1:(length_of_vector_of_means-correlation_interval));
    
    product_of_weights  = vector_of_weights_front.*vector_of_weights_back;
    difference_of_means = vector_of_means_front-vector_of_means_back;
    allan_variance_sum  = sum(product_of_weights.*(difference_of_means.^2));
    
    total_weights(i)  = sum(product_of_weights);
    allan_variance(i) = 0.5*allan_variance_sum/total_weights(i); % write Allan Variance to the output
end % NOTE: END FOR loop 'number_of_correlation_intervals'

%% Plot the results (for debugging)?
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
if flag_do_plots
    figure_title = inputname(1);
    figure_title('_' == figure_title) = ' ';
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 400; right = 100; bottom = 200;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = axes(plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,list_of_correlation_intervals,allan_variance,'b','Linewidth',1.2)
    set(plotAxes,'XScale','log','YScale','log','FontSize',13)
    ylabel(plotAxes,'Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',18)
    title(plotAxes,figure_title,'Interpreter','latex','FontSize',18)
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
