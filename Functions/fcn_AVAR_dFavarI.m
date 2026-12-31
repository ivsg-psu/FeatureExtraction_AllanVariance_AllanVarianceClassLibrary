function dynamic_allan_variance = fcn_AVAR_dFavarI(data,weights,...
                                  list_of_correlation_intervals,varargin)
% fcn_AVAR_dFavarI
%   This function computes dynamic allan variance of irregularly sampled 
%   data 'data' for all the correlation intervals in 
%   'list_of_correlation_intervals'
%
% FORMAT:
%   dynamic_allan_variance = fcn_AVAR_dFavarI(data,weights,...
%                            list_of_correlation_intervals)
%
% INPUTS:
%   data: A Nx1 vector of data points. It contains weighted average of data
%   in a sampling interval.
%   weights: A Nx1 vector containing weights for the 'data'.
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals.
%
% OUTPUTS:
%   dynamic_allan_variance: A Mx1 vector containing dynamic allan varaince 
%   corresponding to the correlation intervals.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_AVAR_favarI
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_dFavarI.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavarI
%   % * Fixed the stop at the second call when the interval list does not
%   %   % start at 1
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavarI
%   % * An interval too long for the window gives NaN (it stopped)
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_dFavarI
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

persistent allan_variance total_weights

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
            fcn_AVAR_checkInputsToFunctions(weights,'dfavar weights');
        catch ME
            assert(strcmp(ME.message,...
                'The weights input must be a N x 1 vector of non-negative numbers, where N is of the form 2^p+2 (p >= 2)'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
        % Check the compatibility between 'data' and 'weights' input
        if numel(data)~=numel(weights)
            error('The data and weights input must be of same length');
        end
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'favar interval');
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
% Calculate Dynamic Allan Variance of irregularly sampled data
if isempty(allan_variance)
    % Initialization Step
    [allan_variance, total_weights] = fcn_AVAR_favarI(data,weights,....
        list_of_correlation_intervals); % Calculate allan variance
else
    % Recurring Step
    number_of_correlation_intervals = numel(list_of_correlation_intervals); % number of correlation intervals
    
    % Weights and means at interval 1. They are always needed, because those
    % at each longer interval are built from the ones before.
    interval_of_means = 1;

    sub_weight_back = weights(1);
    sub_mean_back   = data(1);

    sub_weight_front = weights(2);
    sub_mean_front   = data(2);

    add_weight_front = weights(end-1);
    add_mean_front   = data(end-1);

    add_weight_back = weights(end-2);
    add_mean_back   = data(end-2);

    for i = 1:number_of_correlation_intervals
        % loop over the list of correlation_intervals
        correlation_interval = list_of_correlation_intervals(i); % correlation_interval
        if 2*correlation_interval>=numel(data)-1
            continue % no two such intervals fit in the window: leave NaN
        end % NOTE: END IF statement '2*correlation_interval>=numel(data)-1'

        % Double the averaging length until it reaches the requested interval
        while interval_of_means<correlation_interval
            interval_of_means = 2*interval_of_means;

            sub_sum_back   = sub_weight_front*sub_mean_front+sub_weight_back*sub_mean_back;
            sub_weight_back = sub_weight_front+sub_weight_back;
            if 0 ~= sub_weight_back
                sub_mean_back = sub_sum_back/sub_weight_back;
            else
                sub_mean_back = 0;
            end
            
            sub_sum_front    = sum(weights(1+interval_of_means:2*interval_of_means).* ...
                                   data(1+interval_of_means:2*interval_of_means));
            sub_weight_front = sum(weights(1+interval_of_means:2*interval_of_means));
            if 0 ~= sub_weight_front
                sub_mean_front = sub_sum_front/sub_weight_front;
            else
                sub_mean_front = 0;
            end
            
            add_sum_front    = add_weight_front*add_mean_front+add_weight_back*add_mean_back;
            add_weight_front = add_weight_front+add_weight_back;
            if 0 ~= add_weight_front
                add_mean_front = add_sum_front/add_weight_front;
            else
                add_mean_front = 0;
            end
            
            add_sum_back    = sum(weights(end-2*interval_of_means:end-interval_of_means-1).* ...
                                  data(end-2*interval_of_means:end-interval_of_means-1));
            add_weight_back = sum(weights(end-2*interval_of_means:end-interval_of_means-1));
            if 0 ~= add_weight_back
                add_mean_back = add_sum_back/add_weight_back;
            else
                add_mean_back = 0;
            end
        end % NOTE: END WHILE loop 'interval_of_means<correlation_interval'
        total_weight = total_weights(i)-...
                       sub_weight_front*sub_weight_back+...
                       add_weight_front*add_weight_back;
        change_in_allan_variance = 0.5*(add_weight_front*add_weight_back*(add_mean_front-add_mean_back)^2 - ...
                                        sub_weight_front*sub_weight_back*(sub_mean_front-sub_mean_back)^2);
        
        allan_variance(i) = (total_weights(i)*allan_variance(i)+...
                             change_in_allan_variance)/total_weight;
        total_weights(i)  = total_weight;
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
