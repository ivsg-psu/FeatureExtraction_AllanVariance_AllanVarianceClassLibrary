function fcn_AVAR_plotAVAR(avar,list_of_correlation_time,varargin)
%% fcn_AVAR_plotAVAR
%   This function plots allan variance
%
% FORMAT:
%
%   fcn_AVAR_plotAVAR(avar,list_of_correlation_time,varargin)
%
% INPUTS:
%
%   avar: A M x 1 vector of allan variance corresponding to each
%   correlation time in 'list_of_correlation_time'.
%   list_of_correlation_time: A M x 1 vector containing list of correlation time(s).
%   varargin: figure number.
%
% OUTPUTS:
%
%   A plot of AVAR curve.
%
% This function was written on 2021_05_17 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

flag_check_inputs = 1; % Flag to perform input checking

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
end

if 3 == nargin
    fig_num = varargin{1};
else
    fig = figure;
    fig_num = fig.Number;
end

%% Plot the noise signal
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure(fig_num)
clf
plot(list_of_correlation_time,avar,'b','Linewidth',1.2)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

end