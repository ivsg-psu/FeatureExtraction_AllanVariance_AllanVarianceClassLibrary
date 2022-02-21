function avar_sinusoid = fcn_AVAR_avarSinusoid(amplitude,angular_freq,...
                            list_of_correlation_time,varargin)
%% fcn_AVAR_avarSinusoid
%   This function calculates AVAR of a sinusoid
%
% FORMAT:
%
%   avar_sinusoid = fcn_AVAR_avarSinusoid(amplitude,angular_freq,...
%                   list_of_correlation_time)
%
% INPUTS:
%   amplitude: Amplitude of sine wave [unit].
%   angular_freq: Angular frequency of sine wave [rad/s].
%   list_of_correlation_time: A M x 1 vector containing list of correlation 
%   time(s).
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   avar_sinusoid: A M x 1 vector of AVAR of sinusoid.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_avarSinusoid.m for a full test suite.
%
% This function was written on 2021_11_26 by Satya Prasad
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
    if 3>nargin || 4<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(amplitude,'number');
    catch ME
        assert(strcmp(ME.message,...
            'The amplitude input must be a real number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(angular_freq,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The angular_freq input must be a positive number'));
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
end

% Does the user want to make a plot at the end?
if 4 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Calculate AVAR of Sinusoid
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
avar_sinusoid = (amplitude^2)*...
        (((sin(angular_freq*list_of_correlation_time/2).^2)./...
          (angular_freq*list_of_correlation_time/2)).^2);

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
    plot(list_of_correlation_time,avar_sinusoid,'b','Linewidth',1.2)
    xline(2*pi/angular_freq,'r','Linewidth',1.2);
    grid on
    set(gca,'YScale','log')
    set(gca,'XScale','log')
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
    xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
    legend('AVAR Curve','Sinusoid Frequency','Interpreter','latex','FontSize',13)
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