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
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_AVAR_favar
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_dFavar.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavar
%   % * Fixed the stop at the second call when the interval list does not
%   %   % start at 1
%   % * Fixed the expected error text, so a bad list gives a clear message
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavar
%   % * An interval too long for the window gives NaN (it stopped)
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavar
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

persistent allan_variance

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fig_num variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MIN_NARGIN = 2; % The smallest Number of argument inputs to the function
MAX_NARGIN = 3; % The largest Number of argument inputs to the function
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
    if ~isempty(allan_variance)
        % Are there the right number of inputs?
        narginchk(MIN_NARGIN,MAX_NARGIN);
        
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
                'The list_of_correlation_intervals input must be a M x 1 vector of increasing numbers of form 2^p (p >= 0)'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
    end
end % NOTE: END IF statement '(0==flag_max_speed && 1==flag_check_inputs)'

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
% Calculate Dynamic Allan Variance
if isempty(allan_variance)
    % Initialization Step
    allan_variance = fcn_AVAR_favar(data, list_of_correlation_intervals); % Calculate allan variance
else
    % Recurring Step
    number_of_datapoints = numel(data); % number of data points in the INPUT data
    % number of correlation intervals
    number_of_correlation_intervals = numel(list_of_correlation_intervals);
    
    % Means at interval 1. They are always needed, because the means at each
    % longer interval are built from the ones before.
    interval_of_means = 1;
    sub_mean_back  = data(1);
    sub_mean_front = data(2);
    add_mean_front = data(end-1);
    add_mean_back  = data(end-2);

    for i = 1:number_of_correlation_intervals % loop over the list of correlation_intervals
        correlation_interval = list_of_correlation_intervals(i); % correlation_interval
        if 2*correlation_interval>=number_of_datapoints-1
            continue % no two such intervals fit in the window: leave NaN
        end % NOTE: END IF statement '2*correlation_interval>=number_of_datapoints-1'

        % Double the averaging length until it reaches the requested interval
        while interval_of_means<correlation_interval
            interval_of_means = 2*interval_of_means;
            sub_mean_back  = 0.5*(sub_mean_front+sub_mean_back);
            sub_mean_front = mean(data(1+interval_of_means:2*interval_of_means));
            add_mean_front = 0.5*(add_mean_front+add_mean_back);
            add_mean_back  = mean(data(end-2*interval_of_means:end-interval_of_means-1));
        end % NOTE: END WHILE loop 'interval_of_means<correlation_interval'
        change_in_allan_variance = 0.5*((add_mean_front-add_mean_back)^2 - ...
                                        (sub_mean_front-sub_mean_back)^2)/ ...
                                        (number_of_datapoints-2*correlation_interval-1);
        
        allan_variance(i) = allan_variance(i)+change_in_allan_variance;
    end % NOTE: END FOR loop 'number_of_correlation_intervals'
end % NOTE: END IF statement 'isempty(allan_variance)'
dynamic_allan_variance = allan_variance;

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
if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
