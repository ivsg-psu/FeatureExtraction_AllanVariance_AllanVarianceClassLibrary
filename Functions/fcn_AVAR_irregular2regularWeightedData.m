function [output_data, output_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(dependent_variable, ...
    independent_variable, decimation, min_independent_variable, ...
    max_independent_variable,varargin)
% fcn_AVAR_irregular2regularWeightedData
%   This function converts irregularly sampled data into regularly sampled
%   weighted data.
%
% FORMAT:
%   [output_data, output_weights] = ...
%       fcn_AVAR_irregular2regularWeightedData(dependent_variable, ...
%       independent_variable, decimation, min_independent_variable, ...
%       max_independent_variable)
%
% INPUTS:
%   dependent_variable: A Nx1 vector of dependent data points.
%   For example: white noise
%   independent_variable: A Nx1 vector of independent data points.
%   For example: time
%   decimation: Desired decimation of 'independent_variable'.
%   For example: sampling interval
%   min_independent_variable: Desired minimum value of
%   'independent_variable'. If the input is 'NaN' then
%   min_independent_variable = min(independent_variable);
%   max_independent_variable: Desired maximum value of
%   'independent_variable'. If the input is 'NaN' then
%   max_independent_variable = max(independent_variable);
%
% OUTPUTS:
%   output_data: A Px1 vector of averaged data. Usually P=N.
%   output_weights: A Px1 vector of weights.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_irregular2regularWeightedData.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_irregular2regularWeightedData
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_irregular2regularWeightedData
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fig_num variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MIN_NARGIN = 5; % The smallest Number of argument inputs to the function
MAX_NARGIN = 6; % The largest Number of argument inputs to the function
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
        fcn_AVAR_checkInputsToFunctions(dependent_variable,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The dependent_variable input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(independent_variable,'time vector');
    catch ME
        assert(strcmp(ME.message,...
            'The independent_variable input must be a N x 1 vector of non-decreasing non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    % Check the compatibility between 'dependent_variable' and 'independent_variable'
    if numel(dependent_variable)~=numel(independent_variable)
        error('The %s and %s input must be of same length', inputname(1), inputname(2));
    end
    % Check the 'decimation' input
    fcn_DebugTools_checkInputsToFunctions(decimation,'strictlypositive_1column_of_numbers',1)
    if ~isnan(min_independent_variable)
        % Check the 'min_independent_variable' input
        fcn_DebugTools_checkInputsToFunctions(min_independent_variable,'positive_1column_of_numbers',1)
    end % NOTE: END IF statement '~isnan(min_independent_variable)'
    if ~isnan(max_independent_variable)
        % Check the 'max_independent_variable' input
        fcn_DebugTools_checkInputsToFunctions(max_independent_variable,'strictlypositive_1column_of_numbers',1)
    end % NOTE: END IF statement '~isnan(max_independent_variable)'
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
% Convert irregularly sampled data to regularly sampled weighted data
if isnan(min_independent_variable)
    min_independent_variable = min(independent_variable);
end
if isnan(max_independent_variable)
    max_independent_variable = max(independent_variable);
end
reg_time_vector = (min_independent_variable:decimation:max_independent_variable)';

length_of_output_data = numel(reg_time_vector); % length of the output data
output_data    = nan(length_of_output_data,1); % initialize output data
output_weights = nan(length_of_output_data,1); % initialize output weights
for i = 1:length_of_output_data
    if i < length_of_output_data
        % `0' is replaced with `-1e-6' to avoid errors due to numerical precision
        temp_data = dependent_variable(independent_variable-reg_time_vector(i)>=-1e-6 & ...
                                       independent_variable-reg_time_vector(i+1)<-1e-6);
    else
        % `0' is replaced with `-1e-6' to avoid errors due to numerical precision
        temp_data = dependent_variable(independent_variable-reg_time_vector(i)>=-1e-6);
    end
    output_weights(i) = numel(temp_data);
    if isempty(temp_data)
        output_data(i) = 0;
    else
        output_data(i) = mean(temp_data);
    end
end % NOTE: END FOR loop 'length_of_output_data'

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
