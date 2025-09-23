function avar_quantization = fcn_AVAR_avarQuantization(quantization_noise_coefficient,...
                                list_of_correlation_time,varargin)
%% fcn_AVAR_avarQuantization
%   This function calculates AVAR of quantization noise from quantization 
%   noise coefficient.
%
% FORMAT:
%   avar_quantization = fcn_AVAR_avarQuantization(quantization_noise_coefficient,...
%                       list_of_correlation_time)
%
% INPUTS:
%   quantization_noise_coefficient: Quantization noise coefficient.
%   list_of_correlation_time: A M x 1 vector containing list of correlation time(s).
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   avar_quantization: A M x 1 vector of AVAR of quantization noise.
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_avarQuantization.m for a full test suite.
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
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(quantization_noise_coefficient,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The quantization_noise_coefficient input must be a positive number'));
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

%% Calculate AVAR of Quantization Noise
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
avar_quantization = (3*quantization_noise_coefficient^2)./(list_of_correlation_time.^2);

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
    plot(list_of_correlation_time,avar_quantization,'b','Linewidth',1.2)
    set(gca,'XScale','log','YScale','log','FontSize',13)
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
    xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
end % NOTE: END IF statement 'flag_do_plot'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_avarQuantization'