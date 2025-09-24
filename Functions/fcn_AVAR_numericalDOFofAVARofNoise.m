function degrees_of_freedom = fcn_AVAR_numericalDOFofAVARofNoise(...
    list_of_correlation_intervals,number_of_time_steps,noise_type,...
    noise_properties,number_of_simulations,varargin)
%% fcn_AVAR_numericalDOFofAVARofNoise
%   This function calculates Degrees of Freedom of AVAR of a signal, based 
%   on the noise type.
% 
% FORMAT:
%   degrees_of_freedom = fcn_AVAR_numericalDOFofAVARofNoise(...
%                        list_of_correlation_intervals,...
%                        number_of_time_steps,noise_type)
% 
% INPUTS:
%   list_of_correlation_intervals: A Mx1 vector containing list of 
%   correlation intervals.
%   number_of_time_steps: Length of the signal.
%   noise_type: 
%              'wn'  -> White Noise
%              'rw'  -> Random Walk
%              'fn'  -> Flicker Noise
%              'rrw' -> Rate Random Walk
%              'qn'  -> Quantization Noise
%   noise_properties: Properties of the noise defined by 'noise_type'.
%   number_of_simulations: Number of simulations to estimate dof.
% 
% OUTPUTS:
%   degrees_of_freedom: Degrees of Freedom of AVAR of a signal, based 
%   on the noise type.
%
% Author: Satya Prasad
% Updated: 2025/09/22

MIN_NARGIN = 5;
MAX_NARGIN = 6;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin && 0<varargin{end}
    flag_do_debug = 1; % Flag for debugging
    flag_check_inputs = 1; % Flag to perform input checking
else
    flag_do_debug = 0; % Flag for debugging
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
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals,'avar interval');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_intervals input must be a M x 1 vector of increasing positive integers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(number_of_time_steps,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The number_of_time_steps input must be a positive integer'));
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

%% Calculate DOF of AVAR based on noise type
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
matrix_AVAR = NaN(numel(list_of_correlation_intervals),number_of_simulations);
for index_sim = 1:number_of_simulations
if strcmpi(noise_type,'wn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (white noise)
    [noise_signal,~] = ...
        fcn_AVAR_synthesizeWhiteNoise(noise_properties.power_spectral_density,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'rw')
    % calculate degrees of freedom of the estimator using empirial equation
    % (random walk)
    [noise_signal,~,~] = fcn_AVAR_synthesizeRandomWalk(noise_properties.random_walk_coefficient,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'fn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (flicker noise)
    [~,noise_signal,~] = fcn_AVAR_synthesizeFlicker(noise_properties.flicker_noise_coefficient,...
        noise_properties.flicker_frequency,noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'rrw')
    % calculate degrees of freedom of the estimator using empirial equation
    % (rate random walk)
    [~,noise_signal,~] = fcn_AVAR_synthesizeRateRandomWalk(noise_properties.rate_random_walk_coefficient,...
        noise_properties.sampling_frequency,number_of_time_steps);
elseif strcmpi(noise_type,'qn')
    % calculate degrees of freedom of the estimator using empirial equation
    % (quantization noise)
    [noise_signal,~,~,~] = fcn_AVAR_synthesizeQuantization(noise_properties.K,...
        noise_properties.signal_amplitude,noise_properties.signal_frequency,...
        noise_properties.power_spectral_density,noise_properties.sampling_frequency,number_of_time_steps);
end % NOTE: END IF statement
    matrix_AVAR(:,index_sim) = fcn_AVAR_favar(noise_signal,list_of_correlation_intervals);
end % NOTE: END FOR loop 'number_of_simulations'
degrees_of_freedom = 2*(mean(matrix_AVAR,2).^2)./var(matrix_AVAR,1,2);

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
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_numericalDOFofAVARofNoise'