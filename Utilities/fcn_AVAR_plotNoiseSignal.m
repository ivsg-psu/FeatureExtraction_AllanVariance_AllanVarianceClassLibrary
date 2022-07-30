function fcn_AVAR_plotNoiseSignal(noise_signal,time,varargin)
%% fcn_AVAR_plotNoiseSignal
%   This function plots noise signal
%
% FORMAT:
%   fcn_AVAR_plotNoiseSignal(noise_signal,time)
%
% INPUTS:
%   noise_signal: A N x 1 vector of data points.
%   time: A N x 1 vector of time stamps corresponding to 'noise_signal'.
%   varargin: figure number.
%
% OUTPUTS:
%   A plot of noise signal.
%
% This function was written on 2021_05_17 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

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
        fcn_AVAR_checkInputsToFunctions(noise_signal,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The noise_signal input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(time,'time vector');
    catch ME
        assert(strcmp(ME.message,...
            'The time input must be a N x 1 vector of non-decreasing non-negative numbers'));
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
mag_lb = min(noise_signal);
mag_ub = max(noise_signal);
mag_range = mag_ub-mag_lb;

figure(fig_num)
clf
width = 540; height = 400; right = 100; bottom = 400;
set(gcf, 'position', [right, bottom, width, height])
plot(time,noise_signal,'b')
grid on
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
xlim([time(1) time(end)])
ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])

end