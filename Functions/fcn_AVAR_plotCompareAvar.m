function fcn_AVAR_plotCompareAvar(name_method1,avar_method1,name_method2,...
                                  avar_method2,list_of_correlation_time,...
                                  varargin)
%% fcn_AVAR_plotCompareAvar
%   This function plots AVAR of noise signal computed by two different
%   methods or AVAR of two different noise signals.
%
% FORMAT:
%   fcn_AVAR_plotCompareAvar(name_method1,avar_method1,name_method2,...
%                            avar_method2,list_of_correlation_time)
%
% INPUTS:
%   name_method1: Name of the signal or Name of the method to compute AVAR.
%   avar_method1: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   name_method2: Name of the signal or Name of the method to compute AVAR.
%   avar_method2: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   list_of_correlation_time: A M x 1 vector correlation time at which AVAR
%   is evaluated.
%   varargin: figure number.
%
% OUTPUTS:
%   A plot to compare two AVAR curves.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_plotCompareAvar.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_plotCompareAvar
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
    
    % Check the 'name_method1' input
    fcn_DebugTools_checkInputsToFunctions(name_method1,'_of_char_strings')
    % Check the 'name_method2' input
    fcn_DebugTools_checkInputsToFunctions(name_method2,'_of_char_strings')
    try
        fcn_AVAR_checkInputsToFunctions(avar_method1,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar_method1 input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(avar_method2,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar_method2 input must be a M x 1 vector of non-negative numbers'));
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
% Plot AVAR of different methods
if (nargin==MAX_NARGIN && -1~=varargin{end})
    fig_num = varargin{end};
else
    fig = figure;
    fig_num = fig.Number;
end % NOTE: END IF statement '(nargin==MAX_NARGIN && -1~=varargin{end})'

plotFigure = figure(fig_num);
clf(plotFigure);
width = 540; height = 400; right = 100; bottom = 200;
set(plotFigure, 'position', [right, bottom, width, height])
plotAxes = axes(plotFigure);
hold(plotAxes,'on');
grid(plotAxes,'on');
plot(plotAxes,list_of_correlation_time,avar_method1,'b','Linewidth',1.2)
plot(plotAxes,list_of_correlation_time,avar_method2,'r--','Linewidth',1.2)
set(plotAxes,'XScale','log','YScale','log','FontSize',13)
ylabel(plotAxes,'Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel(plotAxes,'Correlation Time $[s]$','Interpreter','latex','FontSize',18)
legend(plotAxes,name_method1,name_method2,'Location','best','Interpreter','latex','FontSize',13)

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
