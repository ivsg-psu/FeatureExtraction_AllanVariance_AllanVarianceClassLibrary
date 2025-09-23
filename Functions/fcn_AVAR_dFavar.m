function dynamic_allan_variance = fcn_AVAR_dFavar(data,...
                                  list_of_correlation_intervals,varargin)
% fcn_AVAR_dFavar
%   This function computes dynamic allan variance of regularly sampled data 
%   'data' for all the correlation intervals in
%   'list_of_correlation_intervals'. It's a recursive algorithm over
%   correlation intervals.
%
% FORMAT:
%   dynamic_allan_variance = fcn_AVAR_dFavar(data,list_of_correlation_intervals)
%
% INPUTS:
%   data: A Nx1 vector of data points.
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals.
%
% OUTPUTS:
%   dynamic_allan_variance: A Mx1 vector containing dynamic allan varaince 
%   corresponding to the correlation intervals.
%
% EXAMPLES:
%   See the script:
%       script_compare_fcn_AVAR_dFavar_with_fcn_AVAR_favar.m for a full test suite.
%
% Author: Satya Prasad
% Updated: 2025/09/20

persistent allan_variance

MIN_NARGIN = 2;
MAX_NARGIN = 3;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin && 0<varargin{end}
    flag_do_debug = 1; % Flag for debugging
    flag_check_inputs = 1; % Flag to perform input checking
else
    flag_do_debug = 0; % Flag for debugging
    flag_check_inputs = 0; % Flag to perform input checking
end % NOTE: END IF statement 'MAX_NARGIN==nargin && 0<varargin{end}'

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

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
    if ~isempty(allan_variance)
        % Check the input type and domain
        try
            fcn_AVAR_checkInputsToFunctions(data,'dfavar data');
        catch ME
            assert(strcmp(ME.message,...
                'The data input must be a N x 1 vector of real numbers, where N is of the form 2^p+2 (p >= 2)'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
        try
            fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'favar interval');
        catch ME
            assert(strcmp(ME.message,...
                'The list_of_correlation_intervals input must be a M x 1 vector of increasing numbers of form 2^p (p >= 1)'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
    end
end % NOTE: END IF statement 'flag_check_inputs'

%% Calculate Dynamic Allan Variance
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if isempty(allan_variance)
    % Initialization Step
    allan_variance = fcn_AVAR_favar(data, list_of_correlation_intervals); % Calculate allan variance
else
    % Recurring Step
    number_of_datapoints = numel(data); % number of data points in the INPUT data
    % number of correlation intervals
    number_of_correlation_intervals = numel(list_of_correlation_intervals);
    
    for i = 1:number_of_correlation_intervals % loop over the list of correlation_intervals
        correlation_interval = list_of_correlation_intervals(i); % correlation_interval
        
        if 1 == correlation_interval
            sub_mean_back  = data(1);
            sub_mean_front = data(2);
            add_mean_front = data(end-1);
            add_mean_back  = data(end-2);
        else
            sub_mean_back  = 0.5*(sub_mean_front+sub_mean_back);
            sub_mean_front = mean(data(1+correlation_interval:2*correlation_interval));
            add_mean_front = 0.5*(add_mean_front+add_mean_back);
            add_mean_back  = mean(data(end-2*correlation_interval:end-correlation_interval-1));
        end % NOTE: END IF statement '1 == correlation_interval'
        change_in_allan_variance = 0.5*((add_mean_front-add_mean_back)^2 - ...
                                        (sub_mean_front-sub_mean_back)^2)/ ...
                                        (number_of_datapoints-2*correlation_interval-1);
        
        allan_variance(i) = allan_variance(i)+change_in_allan_variance;
    end % NOTE: END FOR loop 'number_of_correlation_intervals'
end % NOTE: END IF statement 'isempty(allan_variance)'
dynamic_allan_variance = allan_variance;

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
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_dFavar'