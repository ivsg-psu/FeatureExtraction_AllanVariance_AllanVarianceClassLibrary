function allan_variance = fcn_AVAR_avarI(data_x,data_t,...
                          list_of_correlation_time,sampling_interval,...
                          min_time,max_time,varargin)
%% coded by Hossein Haeri %%
%% please cite this paper if you used the code: https://ieeexplore.ieee.org/abstract/document/9268459 %%
%% the code estimates the Allan variance of irregularly sampled data (equation (6) in the paper)
% fcn_AVAR_avarI
%   This function computes allan variance of irregularly sampled data. It
%   uses the algorithm presented in the above paper.
%
% FORMAT:
%   allan_variance = fcn_AVAR_avarI(data_x,data_t,...
%                    list_of_correlation_time,...
%                    sampling_interval,min_time,...
%                    max_time)
%
% INPUTS:
%   data_x: A N x 1 vector of data points.
%   data_t: A N x 1 vector of data time stamps. It can't be NaN.
%   list_of_correlation_time: A M x 1 vector containing list of correlation 
%   time(s) which AVAR needs to be evaluated with.
%   sampling_interval: Decides coarseness of the data thereby in allan
%   variance.
%   min_time: Time at which data reception has started. It can be NaN.
%   max_time: Time at which data reception has ended. It can be NaN.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   allan_variance: A Mx1 vector of allan variance corresponding to each
%   correlation time in 'list_of_correlation_time'.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_avarI.m
% 
% This function was written on or before 2026_01_19 by Hossein Haeri; adapted by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_avarI
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_avarI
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
MIN_NARGIN = 6; % The smallest Number of argument inputs to the function
MAX_NARGIN = 7; % The largest Number of argument inputs to the function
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
    
    % Check the 'data_x' input
    fcn_DebugTools_checkInputsToFunctions(data_x,'1column_of_numbers')
    try
        fcn_AVAR_checkInputsToFunctions(data_t,'time vector');
    catch ME
        assert(strcmp(ME.message,...
            'The data_t input must be a N x 1 vector of non-decreasing non-negative numbers'));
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
    % Check the 'sampling_interval' input
    fcn_DebugTools_checkInputsToFunctions(sampling_interval,'strictlypositive_1column_of_numbers',1)
    if ~isnan(min_time)
        % Check the 'min_time' input
        fcn_DebugTools_checkInputsToFunctions(min_time,'positive_1column_of_numbers',1)
    end % NOTE: END IF statement '~isnan(min_time)'
    if ~isnan(max_time)
        % Check the 'max_time' input
        fcn_DebugTools_checkInputsToFunctions(max_time,'strictlypositive_1column_of_numbers',1)
    end % NOTE: END IF statement '~isnan(max_time)'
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
% Calculate Allan Variance of irregularly sampled data
number_of_correlation_time = numel(list_of_correlation_time);
if isnan(min_time)
    min_time = data_t(1);
end % NOTE: END IF statement 'isnan(min_time)'
if isnan(max_time)
    max_time = data_t(end);
end % NOTE: END IF statement 'isnan(max_time)'

% Initialize variable to store allan variance
allan_variance = nan(number_of_correlation_time,1);
% for each window length (tau) in tau_list
for tau_indx = 1:number_of_correlation_time
    correlation_time = list_of_correlation_time(tau_indx); % correlation time
    
    % store the weights accumulatively (this calculates the denominator in 
    % the equation (6) of the paper)
    total_weight = 0;
    
    % store the AVAR samples accumulatively across the time (this 
    % calculates the numerator in the equation (6) of the paper)
    allan_variance_sum = 0;
    
    % for each sliding time t
    for t = min_time:sampling_interval:max_time-2*correlation_time
        % extract data points which fall into the two adjacent windows 1 and 2
        % `0' is replaced with `-1e-6' to avoid errors due to numerical precision
        x_1 = data_x((data_t-t)>=-1e-6 & (data_t-(t+correlation_time))<-1e-6);
        x_2 = data_x((data_t-(t+correlation_time))>=-1e-6 & (data_t-(t+2*correlation_time))<-1e-6);
        
        % count how many points each window contains
        w_1 = numel(x_1);
        w_2 = numel(x_2);
        
        % calculate the weight
        weight = w_1*w_2;
        
        % compute average values of each window
        x_bar_1 = mean(x_1);
        x_bar_2 = mean(x_2);
        
        % if weight is nonzero then
        if ~(0==weight)
            % add the weighted squared difference of averages to allan_variance_sum
            allan_variance_sum = allan_variance_sum + weight*(x_bar_1-x_bar_2)^2;
            % keep track of total weights
            total_weight = total_weight + weight;
        end % NOTE: END IF statement '~(0==weight)'
    end
    % normalize expected value with respect of the weights
    allan_variance(tau_indx) = 0.5*allan_variance_sum/total_weight;
end % NOTE: END FOR loop 'number_of_correlation_time'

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
    plot(plotAxes,list_of_correlation_time,allan_variance,'b','Linewidth',1.2)
    set(plotAxes,'XScale','log','YScale','log','FontSize',13)
    ylabel(plotAxes,'Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Correlation Time $[s]$','Interpreter','latex','FontSize',18)
    title(plotAxes,figure_title,'Interpreter','latex','FontSize',18)
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
