function degrees_of_freedom = fcn_AVAR_numericalDOFofAVARofNoise(...
    list_of_correlation_intervals,number_of_time_steps,noise_type,...
    noise_properties,number_of_simulations,varargin)
%% fcn_AVAR_numericalDOFofAVARofNoise
%   This function calculates Degrees of Freedom of AVAR of a signal, based 
%   on the noise type.
% 
% FORMAT:
%   degrees_of_freedom = fcn_AVAR_numericalDOFofAVARofNoise(...
%                        list_of_correlation_intervals,...
%                        number_of_time_steps,noise_type)
% 
% INPUTS:
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals.
%   number_of_time_steps: Length of the signal.
%   noise_type: 
%              'wn'  -> White Noise
%              'rw'  -> Random Walk
%              'fn'  -> Flicker Noise
%              'rrw' -> Rate Random Walk
%              'qn'  -> Quantization Noise
%   noise_properties: Properties of the noise defined by 'noise_type'.
%   number_of_simulations: Number of simulations to estimate dof.
% 
% OUTPUTS:
%   degrees_of_freedom: Degrees of Freedom of AVAR of a signal, based 
%   on the noise type.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_AVAR_favar
%   fcn_AVAR_synthesizeFlicker
%   fcn_AVAR_synthesizeQuantization
%   fcn_AVAR_synthesizeRandomWalk
%   fcn_AVAR_synthesizeRateRandomWalk
%   fcn_AVAR_synthesizeWhiteNoise
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_numericalDOFofAVARofNoise.m for a full test suite.
%
% This function was written on or before 2026_01_20 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/20

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_numericalDOFofAVARofNoise
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_numericalDOFofAVARofNoise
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
    
    try
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'avar interval');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_intervals input must be a M x 1 vector of increasing positive integers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    % Check the 'number_of_time_steps' input
    fcn_DebugTools_checkInputsToFunctions(number_of_time_steps,'strictlypositive_1column_of_integers',1)
    % Check the 'noise_type' input
    fcn_DebugTools_checkInputsToFunctions(noise_type,'_of_char_strings')
    % Check the 'number_of_simulations' input
    fcn_DebugTools_checkInputsToFunctions(number_of_simulations,'strictlypositive_1column_of_integers',1)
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
% Calculate DOF of AVAR based on noise type
matrix_AVAR = NaN(numel(list_of_correlation_intervals),number_of_simulations);
for index_sim = 1:number_of_simulations
if strcmpi(noise_type,'wn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (white noise)
    [noise_signal,~] = ...
        fcn_AVAR_synthesizeWhiteNoise(noise_properties.power_spectral_density,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'rw')
    % calculate degrees of freedom of the estimator using empirial equation
    % (random walk)
    [noise_signal,~,~] = fcn_AVAR_synthesizeRandomWalk(noise_properties.random_walk_coefficient,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'fn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (flicker noise)
    [~,noise_signal,~] = fcn_AVAR_synthesizeFlicker(noise_properties.flicker_noise_coefficient,...
        noise_properties.flicker_frequency,noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'rrw')
    % calculate degrees of freedom of the estimator using empirial equation
    % (rate random walk)
    [~,noise_signal,~] = fcn_AVAR_synthesizeRateRandomWalk(noise_properties.rate_random_walk_coefficient,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'qn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (quantization noise)
    [noise_signal,~,~,~] = fcn_AVAR_synthesizeQuantization(noise_properties.K,...
        noise_properties.signal_amplitude,noise_properties.signal_frequency,...
        noise_properties.power_spectral_density,noise_properties.sampling_frequency,number_of_time_steps);
end % NOTE: END IF statement
    matrix_AVAR(:,index_sim) = fcn_AVAR_favar(noise_signal,list_of_correlation_intervals);
end % NOTE: END FOR loop 'number_of_simulations'
degrees_of_freedom = 2*(mean(matrix_AVAR,2).^2)./var(matrix_AVAR,1,2);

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
    plot(plotAxes,list_of_correlation_intervals,degrees_of_freedom,'b','Linewidth',1.2)
    set(plotAxes,'XScale','log','FontSize',13)
    ylabel(plotAxes,'AVAR DOF','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',18)
    title(plotAxes,figure_title,'Interpreter','latex','FontSize',18)
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
