function fcn_plotDAVAR(davar, list_of_correlation_time, time_steps, varargin)
%% fcn_plotDAVAR
%   This function plots dynamic allan variance
%
% FORMAT:
%
%   fcn_plotDAVAR(davar, list_of_correlation_time, time_steps, varargin)
%
% INPUTS:
%
%   davar: A N x M matrix of dynamicc allan variance corresponding to each
%   correlation time in 'correlation_time' and instance in 'time_steps'.
%   list_of_correlation_time: A M x 1 vector containing list of correlation time(s).
%   time_steps: A N x 1 vector at which DAVAR is evaluated.
%   varargin: figure number.
%
% OUTPUTS:
%
%   A plot of DAVAR curve.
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
    if 3>nargin || 4<nargin
        error('Incorrect number of input arguments')
    end
end

if 4 == nargin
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
[correlation_time_grid,time_step_grid] = meshgrid(list_of_correlation_time,...
                                         time_steps); % generate grid of correlation time and time-step
figure(fig_num)
surf(correlation_time_grid,time_step_grid,davar)
set(gca,'XScale','log')
set(gca,'ZScale','log')
set(gca,'Xdir','reverse','Ydir','reverse')
xlabel('Correlation Time [s]')
ylabel('Time Step')
zlabel('DAVAR')

end