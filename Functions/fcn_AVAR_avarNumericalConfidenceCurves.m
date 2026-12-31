function [allan_variance,lower_confidence_curve,upper_confidence_curve] = ...
    fcn_AVAR_avarNumericalConfidenceCurves(data,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,varargin)
%% fcn_AVAR_avarNumericalConfidenceCurves
%   This function computes allan variance of regularly sampled data 'data'
%   for all the correlation intervals in 'list_of_correlation_intervals'.
%   It uses a recursive algorithm, inspired from FFT, over simple averages 
%   along correlation intervals.
%
% FORMAT:
%
%   [allan_variance,lower_confidence_curve,upper_confidence_curve] = ...
%   fcn_AVAR_avarNumericalConfidenceCurves(data,list_of_correlation_intervals,...
%   confidence_coefficient,noise_type)
%
% INPUTS:
%
%   data: A Nx1 vector of data points. N should be of form 2^p+1 (p >= 2).
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals. Each interval must be of the form 2^p (p >= 0),
%   and each must be twice the one before it.
%   confidence_coefficient: A confidence level between 0 and 1 to estimate
%   confidence and detection curves.
%   noise_type:
%              'wn'  -> White Noise
%              'rw'  -> Random Walk
%              'fn'  -> Flicker Noise
%              'rrw' -> Rate Random Walk
%              'qn'  -> Quantization Noise
%   noise_properties: Properties of the noise defined by 'noise_type'.
%   number_of_simulations: Number of simulations to estimate dof.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   allan_variance: A Mx1 vector containing allan variance corresponding to 
%   the correlation intervals.
%   lower_confidence_curve: Lower bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%   upper_confidence_curve: Upper bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_AVAR_favar
%   fcn_AVAR_numericalDOFofAVARofNoise
%   fcn_DebugTools_checkInputsToFunctions
%   Statistics and Machine Learning Toolbox (icdf)
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_avarNumericalConfidenceCurves.m for a full test suite.
%
% This function was written on or before 2026_01_20 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/20

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_avarNumericalConfidenceCurves
%   % * Fixed the expected error texts, so bad data or a bad interval list
%   %   % gives a clear message
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_avarNumericalConfidenceCurves
%   % * When data is trimmed, the caller's interval list is kept; an
%   %   % interval too long for the data gives NaN
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_avarNumericalConfidenceCurves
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
    
    try
        fcn_AVAR_checkInputsToFunctions(data,'favar dataT');
    catch ME
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers, where N >= 3'));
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
    try
        fcn_AVAR_checkInputsToFunctions(confidence_coefficient,'probability');
    catch ME
        assert(strcmp(ME.message,...
            'The confidence_coefficient input must lie between 0 and 1'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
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

p = floor(log2(numel(data)-1));
if 2^p+1 ~= numel(data)
    data = data(1:2^p+1);
    warning(['Data is trimmed to its first %.0f points (2^p+1) before estimating AVAR using FAVAR. ' ...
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
% Calculate Allan Variance as well as lower/upper bounds
% number of data points in the INPUT data
number_of_datapoints = numel(data);

% Estimate allan variance
allan_variance = fcn_AVAR_favar(data,list_of_correlation_intervals);

% calculate degrees of freedom of the estimator using simulations
dof_numerical = fcn_AVAR_numericalDOFofAVARofNoise(list_of_correlation_intervals,...
                number_of_datapoints,noise_type,noise_properties,number_of_simulations);

chi1_squared = icdf('Chisquare',0.5*(1-confidence_coefficient),dof_numerical);
chi2_squared = icdf('Chisquare',0.5*(1+confidence_coefficient),dof_numerical);

% calculate lower and upper confidence surfaces using eq.(31)
lower_confidence_curve = (dof_numerical.*allan_variance)./chi2_squared;
upper_confidence_curve = (dof_numerical.*allan_variance)./chi1_squared;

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
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 400; right = 100; bottom = 200;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = axes(plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,list_of_correlation_intervals,allan_variance,'b','Linewidth',1.2)
    plot(plotAxes,list_of_correlation_intervals,lower_confidence_curve,'b--','Linewidth',1.2)
    plot(plotAxes,list_of_correlation_intervals,upper_confidence_curve,'b-.','Linewidth',1.2)
    set(plotAxes,'XScale','log','YScale','log','FontSize',13)
    ylabel(plotAxes,'Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',17)
    legend(plotAxes,'Numerical AVAR','Lower Bound','Upper Bound','location','best','Interpreter','latex','FontSize',13)
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
