function mean_squared_error = fcn_AVAR_mseMA(power_spectral_density,...
                              random_walk_coefficient,window_length,...
                              sampling_interval,noise_model,varargin)
%% fcn_AVAR_mseMA
%   This function calculates the mean squared error (MSE) of a moving
%   average (MA) filter. The formulas treat the noise as continuous in time,
%   so they fit sampled data best when the window is long.
%
% FORMAT:
%   mean_squared_error = ...
%       fcn_AVAR_mseMA(power_spectral_density,random_walk_coefficient,...
%       window_length,sampling_interval,noise_model,(time_vector))
%
% INPUTS:
%   power_spectral_density: Power spectral density of white noise [unit^2 s].
%   random_walk_coefficient: Noise coefficient for random walk [unit/sqrt(s)].
%   window_length: Window length of MA filter [samples].
%   sampling_interval: Sampling interval [s].
%   noise_model:
%       1-> Random walk corrupted by white noise
%       2-> Constant corrupted by random walk and white noise
%   varargin: time_vector, a N x 1 vector of times [s], needed for noise
%   model 2. The random walk is taken to be zero at time 0 and to exist
%   before it, so the filter's window is always full.
%
%   This function makes no plot, so it takes no figure number and has no
%   fast mode: the sixth input is always the time vector.
%
% OUTPUTS:
%   mean_squared_error: Mean squared error [unit^2]. One number for noise
%   model 1, a N x 1 vector for noise model 2.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_mseMA.m for a full test suite.
%
% This function was written on 2023_09_08 by Satya Prasad
% Questions or comments? szm888@psu.edu

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_mseMA
%   % * Fixed noise model 2 at times shorter than the window, where the
%   %   % mean squared error could come out negative
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_mseMA
%   % * Moved here from the MAFilter repo; same inputs, same results
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Debugging and Input checks
flag_do_debug     = 0; % Flag to print on entry to and exit from the function
flag_check_inputs = 1; % Flag to perform input checking

% Check to see if we are externally setting debug mode to be "on"
MATLABFLAG_AVAR_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
MATLABFLAG_AVAR_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
if ~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)
    flag_do_debug = str2double(MATLABFLAG_AVAR_FLAG_DO_DEBUG);
    flag_check_inputs = str2double(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS);
end

if 1==flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end

%% check input arguments?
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
if 1==flag_check_inputs
    % Are there the right number of inputs?
    if 5>nargin || 6<nargin
        error('Incorrect number of input arguments')
    end

    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(power_spectral_density,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The power_spectral_density input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(random_walk_coefficient,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The random_walk_coefficient input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(window_length,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The window_length input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(sampling_interval,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The sampling_interval input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    if 6==nargin
        time_vector = varargin{1};
        try
            fcn_AVAR_checkInputsToFunctions(time_vector,'time vector');
        catch ME
            assert(strcmp(ME.message,...
                'The time_vector input must be a N x 1 vector of non-decreasing non-negative numbers'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
    end % NOTE: END IF statement '6==nargin'
end % NOTE: END IF statement '1==flag_check_inputs'

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 1==noise_model
    mean_squared_error = ...
        power_spectral_density/(window_length*sampling_interval) + ...
        (random_walk_coefficient^2)*window_length*sampling_interval/3;

elseif 2==noise_model
    time_vector     = varargin{1};
    window_duration = window_length*sampling_interval; % [s]
    % Mean square of the window's average of the random walk, divided by
    % random_walk_coefficient^2. The random walk is zero at time 0.
    random_walk_part = time_vector-2*window_duration/3;
    % At early times the window reaches back before time 0
    flag_early = time_vector<window_duration;
    early_time = time_vector(flag_early);
    random_walk_part(flag_early) = ...
        (early_time.^3+(window_duration-early_time).^3)/(3*window_duration^2);
    mean_squared_error = ...
        power_spectral_density/window_duration + ...
        (random_walk_coefficient^2)*random_walk_part;
end % NOTE: END IF statement 'noise_model'

%% Plot the results (for debugging)?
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
% (this function makes no plot)

if 1==flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end % Ends main function
