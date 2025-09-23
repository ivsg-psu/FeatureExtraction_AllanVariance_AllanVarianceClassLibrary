function rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(...
                                        avar,list_of_correlation_time,varargin)
%% fcn_AVAR_characterizeRateRandomWalk
%   This function characterizes rate random walk noise from AVAR of the data.
%
%% Reference:
% Jerath, Kshitij & Brennan, Sean & Lagoa, Constantino. (2017). Bridging the 
% gap between sensor noise modeling and sensor characterization. 
% Measurement. 116. 10.1016/j.measurement.2017.09.012.
% 
% FORMAT:
%   rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(avar, ...
%                                  list_of_correlation_time)
%
% INPUTS:
%   avar: AVAR of rate random walk.
%   list_of_correlation_time: List of correlation time corresponding to 'avar' [s].
%
% OUTPUTS:
%   rate_random_walk_coefficient: Noise coefficient for rate random walk [unit/s^(3/2)].
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_characterizeRateRandomWalk.m for a full test suite.
%
% Author: Satya Prasad
% Updated: 2025/09/20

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
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(avar,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_time,'correlation time');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_time input must be a M x 1 vector of increasing positive numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end % NOTE: END IF statement 'flag_check_inputs'

%% Linear Regression to estimate noise coefficient
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
T_RRW   = list_of_correlation_time;
sigma_A = avar;
W       = diag(10.^round(log10(sigma_A)));
temp    = (T_RRW')*W*T_RRW;
C_RRW   = (eye(size(temp))/temp)*(T_RRW')*W*sigma_A;

rate_random_walk_coefficient = sqrt(3*C_RRW);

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

end % NOTE: END function 'fcn_AVAR_characterizeRateRandomWalk'