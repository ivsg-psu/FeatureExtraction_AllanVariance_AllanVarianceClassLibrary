function optimal_interval = fcn_AVAR_optimalCorrelationIntervalUsingAVAR(...
                            allan_variance,list_of_correlation_intervals,...
                            varargin)
% fcn_AVAR_optimalCorrelationIntervalUsingAVAR
%   This function computes correlation interval at which allan variance is
%   minimized.
%   Preference 1: Minimum correlation interval at which the first
%   truss/minimum is visible.
%   Preference 2: Correlation interval at which allan variance is
%   minimized.
%
% FORMAT:
%
%   optimal_interval = fcn_AVAR_optimalCorrelationIntervalUsingAVAR(...
%                      allan_variance,list_of_correlation_intervals)
%
% INPUTS:
%
%   allan_variance: A Mx1 vector of allan variance.
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   optimal_interval: An optimal interval/window length at which allan
%   variance is minimized.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_optimalCorrelationIntervalUsingAVAR.m 
%       for a full test suite.
%
% This function was written on 2021_05_15 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

flag_do_debug = 0; % Flag to plot the results for debugging
flag_do_plot  = 0; % Flag to plot the results
flag_check_inputs = 1; % Flag to perform input checking

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end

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
    % Are there the right number of inputs?
    if 2>nargin || 3<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(allan_variance,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The allan_variance input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'avar interval');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_intervals input must be a M x 1 vector of increasing positive integers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

% Does the user want to make a plot at the end?
if 3 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Calculate Optimal Interval
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Change in allan variance. As the correlation interval is strictly
% increasing, the sign of derivative of AVAR curve is same as the sign of 
% change in allan variance
change_in_avar = diff(allan_variance);
length_of_change_in_avar = numel(change_in_avar);

% If there is a minimum/truss in AVAR curve, the sign of derivatives will
% change across the minimum implies the product of successive derivatives
% will have non-positive sign.
product_of_succesive_derivatives = ...
    change_in_avar(1:length_of_change_in_avar-1).*...
    change_in_avar(2:length_of_change_in_avar); 
list_of_optimal_intervals = list_of_correlation_intervals(...
    [false; (0>=product_of_succesive_derivatives)]);

% Optimal interval will be the minimum interval where the sign of 
% derivative of the AVAR curve changes
if ~isempty(list_of_optimal_intervals)
    optimal_interval = list_of_optimal_intervals(1);
else
    [~,ind] = min(allan_variance);
    optimal_interval = list_of_correlation_intervals(ind);
    warning('Derivative of AVAR curve is not changing the sign.');
end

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
    hold on
    plot(list_of_correlation_intervals,allan_variance,'b','Linewidth',1.2)
    xline(optimal_interval,'r','Linewidth',1.2);
    grid on
    set(gca,'XScale','log')
    set(gca,'YScale','log')
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
    xlabel('Correlation Interval [Number of Samples]','Interpreter','latex','FontSize',13)
    legend('AVAR Curve', 'Optimal Interval','Interpreter','latex','FontSize',13)
    % Get handle to current axes.
    ax = gca;
    % Set x and y font sizes.
    ax.XAxis.FontSize = 13;
    ax.YAxis.FontSize = 13;
    
end

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end