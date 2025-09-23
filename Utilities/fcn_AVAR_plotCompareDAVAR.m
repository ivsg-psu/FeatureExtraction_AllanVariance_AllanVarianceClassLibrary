function fcn_AVAR_plotCompareDAVAR(name_method1, davar_method1, ...
                                   name_method2, davar_method2, ...
                                   list_of_correlation_time, time_steps, varargin)
%% fcn_AVAR_plotCompareDAVAR
%   This function plots dynamic allan variance
%
% FORMAT:
%   fcn_AVAR_plotCompareDAVAR(name_method1, davar_method1, name_method2, ...
%                             davar_method2, list_of_correlation_time, time_steps)
%
% INPUTS:
%   name_method1: Method name
%   davar_method1: A N x M matrix of dynamicc allan variance corresponding 
%   to each correlation time in 'correlation_time' and instance in 
%   'time_steps' using 'name_method1'.
%   name_method2: Method name
%   davar_method2: A N x M matrix of dynamicc allan variance corresponding 
%   to each correlation time in 'correlation_time' and instance in 
%   'time_steps' using 'name_method2'.
%   list_of_correlation_time: A M x 1 vector containing list of correlation time(s).
%   time_steps: A N x 1 vector at which DAVAR is evaluated.
%   varargin: figure number.
%
% OUTPUTS:
%   A plot of DAVAR curve.
%
% Author: Satya Prasad
% Updated: 2025/09/20

MIN_NARGIN = 6;
MAX_NARGIN = 7;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin
    fig_num = varargin{end};
else
    fig = figure;
    fig_num = fig.Number;
end % NOTE: END IF statement 'MAX_NARGIN==nargin'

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
[correlation_time_grid,time_step_grid] = meshgrid(list_of_correlation_time,...
                                         time_steps); % generate grid of correlation time and time-step
figure(fig_num)
clf
subplot(2,1,1)
waterfall(correlation_time_grid,time_step_grid,davar_method1)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Xdir','reverse','Ydir','reverse')
title(name_method1,'Interpreter','latex','FontSize',11)
xlabel('Correlation Time [s]','Interpreter','latex','FontSize',11)
ylabel('Time Step','Interpreter','latex','FontSize',11)
zlabel('DAVAR $[Unit^2]$','Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;

subplot(2,1,2)
waterfall(correlation_time_grid,time_step_grid,davar_method2)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Xdir','reverse','Ydir','reverse')
title(name_method2,'Interpreter','latex','FontSize',11)
xlabel('Correlation Time [s]','Interpreter','latex','FontSize',11)
ylabel('Time Step','Interpreter','latex','FontSize',11)
zlabel('DAVAR $[Unit^2]$','Interpreter','latex','FontSize',11)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 11;
ax.YAxis.FontSize = 11;

end % NOTE: END function 'fcn_AVAR_plotCompareDAVAR'