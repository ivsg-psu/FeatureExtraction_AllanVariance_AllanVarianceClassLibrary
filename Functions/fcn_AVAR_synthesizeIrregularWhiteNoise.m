function [ireg_white_noise,ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,...
    sampling_frequency,number_of_time_steps,synthesis_method,upsampling_factor,...
    ireg_time_vector,varargin)
%% fcn_AVAR_synthesizeIrregularWhiteNoise
%   This function synthesizes irregularly sampled white noise characterized 
%   by 'power_spectral_density'.
%
% FORMAT:
%   [ireg_white_noise,ireg_time_vector] = ...
%       fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,...
%       sampling_frequency,number_of_time_steps,synthesis_method,...
%       upsampling_factor,ireg_time_vector)
%
% INPUTS:
%   power_spectral_density: Power spectral density of white noise [unit^2-s].
%   sampling_frequency: Expected sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of output.
%   synthesis_method: Method to synthesize irregularly sampled data.
%       missing_data: A regularly sampled signal is synthesized at a 
%           frequency 'upsampling_factor*sampling_frequency'. Later it 
%           is downsampled irregularly to a frequency 'sampling_frequency'.
%       nonuniform_timestamp: A regularly sampled signal is synthesized at a 
%           frequency 'sampling_frequency'. Later an irregular timestamp
%           is mapped to the noise.
%   upsampling_factor: Factor to upsample the actual white noise. Only for 
%   'missing_data' method.
%   ireg_time_vector: A 'number_of_time_steps x 1' vector of time 
%   corresponding to 'ireg_white_noise'. It can be empty.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   ireg_white_noise: A 'number_of_time_steps x 1' vector of irregularly 
%   sampled white noise.
%   ireg_time_vector: A 'number_of_time_steps x 1' vector of time 
%   corresponding to 'ireg_white_noise'.
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_synthesizeIrregularWhiteNoise.m for a full test suite.
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeIrregularWhiteNoise
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeIrregularWhiteNoise
%   % * Plotting calls name their figure and axes; the plot is unchanged

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fig_num variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MIN_NARGIN = 6; % The smallest Number of argument inputs to the function
MAX_NARGIN = 7; % The largest Number of argument inputs to the function
flag_max_speed = 0; % The default. This runs code with all error checking
flag_do_debug  = 0; % The default. This runs code with no plotting
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_LAPS_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
    MATLABFLAG_LAPS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
    if ~isempty(MATLABFLAG_LAPS_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS)
        flag_do_debug = str2double(MATLABFLAG_LAPS_FLAG_DO_DEBUG);
        flag_check_inputs = str2double(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS);
    end % NOTE: END IF statment '~isempty(MATLABFLAG_LAPS_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS)'
end % NOTE: END IF statment '(nargin==MAX_NARGIN && isequal(varargin{end},-1))'

if 1==flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statment 'flag_do_debug'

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
if (0==flag_max_speed && 1==flag_check_inputs)
    % Are there the right number of inputs?
    narginchk(MIN_NARGIN,MAX_NARGIN);
    
    % Check the 'power_spectral_density' input
    fcn_DebugTools_checkInputsToFunctions(power_spectral_density,'strictlypositive_1column_of_numbers',1)
    % Check the 'sampling_frequency' input
    fcn_DebugTools_checkInputsToFunctions(sampling_frequency,'strictlypositive_1column_of_numbers',1)
    % Check the 'number_of_time_steps' input
    fcn_DebugTools_checkInputsToFunctions(number_of_time_steps,'strictlypositive_1column_of_integers',1)
    % Check the 'synthesis_method' input
    fcn_DebugTools_checkInputsToFunctions(synthesis_method,'_of_char_strings')
    % Check the 'upsampling_factor' input
    if ~isempty(upsampling_factor)
        fcn_DebugTools_checkInputsToFunctions(upsampling_factor,'strictlypositive_1column_of_numbers',1)
    end % NOTE: END IF statement '~isempty(upsampling_factor)'
    if ~isempty(ireg_time_vector)
        try
            fcn_AVAR_checkInputsToFunctions(ireg_time_vector,'time vector');
        catch ME
            assert(strcmp(ME.message,...
                'The ireg_time_vector input must be a N x 1 vector of non-decreasing non-negative numbers'));
            fprintf(1, '%s\n\n', ME.message)
            return;
        end
    end % NOTE: END IF statement '~isempty(ireg_time_vector)'
end % NOTE: END IF statement '(0==flag_max_speed && 1==flag_check_inputs)'

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed && nargin==MAX_NARGIN)
    temp = varargin{end};
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        fig_num = temp;
        flag_do_plots = 1;
    end % NOTE: END IF statement '~isempty(temp)'
end % NOTE: END IF statement '(0==flag_max_speed && nargin==MAX_NARGIN)'

%% Synthesize irregularly sampled White Noise
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
mean_white_noise = 0; % default value
if strcmp(synthesis_method,'missing_data')
    %% Derived parameters
    % actual length of white noise synthesized
    actual_number_of_time_steps = ceil(upsampling_factor*number_of_time_steps-...
                                  upsampling_factor+1);
    % actual frequency at which white noise is synthesized
    actual_frequency     = upsampling_factor*sampling_frequency;
    variance_white_noise = power_spectral_density*actual_frequency;
    sampling_interval    = 1/actual_frequency;
    
    %% Noise synthesis: White Noise
    white_noise = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                          actual_number_of_time_steps,1); % white noise
    
    if isempty(ireg_time_vector)
        indices_of_irregularly_sampled_data = ...
            sort(randperm(actual_number_of_time_steps,number_of_time_steps))';
        % time at which data is sampled
        ireg_time_vector = sampling_interval*(indices_of_irregularly_sampled_data-1);
    else
        indices_of_irregularly_sampled_data = ...
            round(actual_frequency*ireg_time_vector)+1;
    end % NOTE: END IF statement 'isempty(ireg_time_vector)'
    % irregularly sampled white noise
    ireg_white_noise = white_noise(indices_of_irregularly_sampled_data);
    
elseif strcmp(synthesis_method,'nonuniform_timestamp')
    %% Derived parameters
    variance_white_noise = power_spectral_density*sampling_frequency;
    sampling_interval    = 1/sampling_frequency;
    
    %% Noise synthesis: White Noise
    ireg_white_noise = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                               number_of_time_steps,1); % white noise
    if isempty(ireg_time_vector)
        ireg_time_vector = sampling_interval*(number_of_time_steps-1)*sort(rand(number_of_time_steps,1));
    end % NOTE: END IF statement 'isempty(ireg_time_vector)'
end % NOTE: END IF statement 'strcmp(synthesis_method,'missing_data')'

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
if flag_do_plots
    mag_lb = min(ireg_white_noise);
    mag_ub = max(ireg_white_noise);
    mag_range = mag_ub-mag_lb;
    
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 400; right = 100; bottom = 200;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = axes(plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,ireg_time_vector,ireg_white_noise,'b.','MarkerSize',8)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Measurement $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Time $[s]$','Interpreter','latex','FontSize',18)
    xlim(plotAxes,[ireg_time_vector(1) ireg_time_vector(end)])
    ylim(plotAxes,[mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_synthesizeIrregularWhiteNoise'