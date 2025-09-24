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
%   correlation intervals. Each interval must be of the form 2^p (p >= 1).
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
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_avarNumericalConfidenceCurves.m for a full test suite.
%
% Author: Satya Prasad
% Updated: 2025/09/22

MIN_NARGIN = 6;
MAX_NARGIN = 7;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin && 0<varargin{end}
    flag_do_debug = 1; % Flag for debugging
    flag_do_plot  = 1; % Flag to plot the results
    flag_check_inputs = 1; % Flag to perform input checking
    
    fig_num = varargin{end};
else
    flag_do_debug = 0; % Flag for debugging
    flag_do_plot  = 0; % Flag to plot the results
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
    % Check the input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(data,'favar dataT');
    catch ME
        fprintf(1, '%s\n\n', ME.message)
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers, where N >= 5'));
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
    try
        fcn_AVAR_checkInputsToFunctions(confidence_coefficient,'probability');
    catch ME
        assert(strcmp(ME.message,...
            'The confidence_coefficient input must lie between 0 and 1'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(noise_type,'string');
    catch ME
        assert(strcmp(ME.message,...
            'The noise_type input must be string'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(number_of_simulations,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The number_of_simulations input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end % NOTE: END IF statement 'flag_check_inputs'

p = floor(log2(numel(data)-1));
if 2^p+1 ~= numel(data)
    data = data(1:2^p+1);
    list_of_correlation_intervals = 2.^(0:p-2)';
    warning('Data is trimmed to the nearest power of 2 before estimating AVAR using FAVAR.')
end
%% Calculate Allan Variance as well as lower/upper bounds
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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
if flag_do_plot
    figure(fig_num)
    clf
    width = 540; height = 400; right = 100; bottom = 200;
    set(gcf, 'position', [right, bottom, width, height])
    hold on
    grid on
    plot(list_of_correlation_intervals,allan_variance,'b','Linewidth',1.2)
    plot(list_of_correlation_intervals,lower_confidence_curve,'b--','Linewidth',1.2)
    plot(list_of_correlation_intervals,upper_confidence_curve,'b-.','Linewidth',1.2)
    set(gca,'XScale','log','YScale','log','FontSize',13)
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
    xlabel('Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',17)
    legend('Numerical AVAR','Lower Bound','Upper Bound','location','best','Interpreter','latex','FontSize',13)
end % NOTE: END IF statement 'flag_do_plot'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_avarNumericalConfidenceCurves'