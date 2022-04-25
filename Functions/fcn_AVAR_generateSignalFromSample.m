function [output_signal,output_time,noise_coefficients] = ...
    fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
    output_signal_length,noise_type)
%% fcn_AVAR_generateSignalFromSample
%   This function generates an output signal that is similar to the input
%   signal by estimating noise properties of the input signal via curve
%   fitting the AVAR curve. It presently estimate properties of white
%   noise, random walk, and flicker noise.
%
% FORMAT:
%   [output_signal,output_time,noise_coefficients] = ...
%   fcn_AVAR_generateSignalFromSample(input_signal,input_time,...
%   output_signal_length,noise_type)
%
% INPUTS:
%   input_signal: A Nx1 vector of input signal.
%   input_time: A Nx1 vector of input time.
%   output_signal_length: Desired length of output.
%   noise_type: Possible noise types.
%
% OUTPUTS:
%   output_signal: A 'output_signal_length x 1' vector of output signal.
%   output_time: A 'output_signal_length x 1' vector of output signal.
%   noise_coefficients: MATLAB cell containing noise coefficients.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_generateSignalFromSample.m for a full test suite.
%
% This function was written on 2022_04_05 by Satya Prasad
% Questions or comments? szm888@psu.edu

flag_do_plot      = 1; % Flag to plot the results
flag_do_debug     = 1; % Flag to plot the results for debugging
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
    if 4~=nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(input_signal,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The input_signal input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(input_time,'time vector');
    catch ME
        assert(strcmp(ME.message,...
            'The input_time input must be a N x 1 vector of non-decreasing non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(output_signal_length,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The output_signal_length input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Generate output signal similar to the input signal
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Plot input noise
if flag_do_plot
    fcn_AVAR_plotNoiseSignal(input_signal,input_time)
end % NOTE: END flag_doPlot

%% Estimate AVAR using FAVAR algorithm
p = floor(log2(size(input_signal,1)-1));
input_list_of_correlation_intervals = 2.^(1:p-2)';
input_avar = fcn_AVAR_favar(input_signal,input_list_of_correlation_intervals);

%% Estimate noise coefficient
sampling_interval = mean(diff(input_time));
avar = input_avar(1:min(9,numel(input_avar)));
list_of_correlation_time = sampling_interval*...
                           input_list_of_correlation_intervals(1:numel(avar));
noise_coefficients = fcn_AVAR_characterizeNoiseSignal(avar,...
                     list_of_correlation_time,noise_type);

%% Generate noise
sampling_frequency = 1/sampling_interval;
output_time   = sampling_interval*(0:output_signal_length-1)';
output_signal = zeros(output_signal_length,1);
if any(ismember(noise_type,'wn'))
    white_noise   = fcn_AVAR_generateWhiteNoise(noise_coefficients{1},...
        sampling_frequency,output_signal_length); % generate white noise
    output_signal = output_signal+white_noise;
end
if any(ismember(noise_type,'rw'))
    random_walk   = fcn_AVAR_generateRandomWalk(noise_coefficients{2},...
        sampling_frequency,output_signal_length); % generate random walk
    output_signal = output_signal+random_walk; 
end
if any(ismember(noise_type,'fn'))
    flicker_frequency = sampling_frequency/1000; % Assumption
    [~,flicker_noise] = fcn_AVAR_generateFlicker(noise_coefficients{3},...
        flicker_noise_coefficient,flicker_frequency,sampling_frequency,...
        output_signal_length);
    output_signal = output_signal+flicker_noise;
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
if flag_do_debug
    %% Plot output noise
    fcn_AVAR_plotNoiseSignal(output_signal,output_time);
    
    %% Plot AVAR of output signal
    p = floor(log2(size(output_signal,1)-1));
    output_list_of_correlation_intervals = 2.^(1:p-2)';
    output_avar = fcn_AVAR_favar(output_signal,...
                  output_list_of_correlation_intervals);
    figure()
    clf
    plot(sampling_interval*input_list_of_correlation_intervals,input_avar,'b',...
         'Linewidth',1.2)
    hold on
    plot(sampling_interval*output_list_of_correlation_intervals,output_avar,'r',...
         'Linewidth',1.2)
    grid on
    set(gca,'YScale','log')
    set(gca,'XScale','log')
    legend('Sample','Generated','Interpreter','latex','FontSize',13)
    ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
    xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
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