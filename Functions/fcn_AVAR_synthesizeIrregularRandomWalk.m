function [ireg_random_walk,ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,...
    sampling_frequency,number_of_time_steps,synthesis_method,upsampling_factor,...
    ireg_time_vector,fig_num,options)
%% fcn_AVAR_synthesizeIrregularRandomWalk
%   This function synthesizes irregularly sampled random walk noise 
%   characterized by random_walk_coefficient.
%
% FORMAT:
%   [ireg_random_walk,ireg_time_vector] = ...
%       fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient,...
%       sampling_frequency,number_of_time_steps,synthesis_method,...
%       upsampling_factor,ireg_time_vector,Seed=5,FigNum=1)
%
% INPUTS:
%   random_walk_coefficient: Noise coefficient for random walk [unit/sqrt(s)].
%   sampling_frequency: Target sampling frequency [Hz].
%   number_of_time_steps: Desired length of output.
%   synthesis_method: Method to synthesize irregularly sampled data.
%       missing_data: A regularly sampled signal is synthesized at a 
%           frequency 'upsampling_factor*sampling_frequency'. Later it 
%           is downsampled irregularly to a frequency 'sampling_frequency'.
%       nonuniform_timestamp: A regularly sampled signal is synthesized at a 
%           frequency 'sampling_frequency'. Later an irregular timestamp
%           is mapped to the noise.
%   upsampling_factor: Factor to upsampled actual random walk.
%   ireg_time_vector: A 'number_of_time_steps x 1' vector of time 
%   corresponding to 'ireg_random_walk'. It can be empty.
%
%   (OPTIONAL INPUTS, by name, in any order)
%
%   Seed: a whole number, 0 or larger. The same seed gives the same random
%   numbers at every call, and MATLAB's own random numbers are left alone.
%   Default, or []: the numbers come from MATLAB's current random stream.
%   WARNING: two functions given the same seed draw the SAME random numbers.
%   White noise and a random walk made with one seed and then added are not
%   independent, and that changes the Allan variance of the sum. Use a
%   different seed for each signal, and for each repetition in a loop.
%
%   FigNum: figure number to plot into. [] (the default) makes no plot; -1
%   also skips the input checks (fast mode). The figure number may still be
%   given without its name as the last input, for existing callers.
%
% OUTPUTS:
%   ireg_random_walk: A 'number_of_time_steps x 1' vector of irregularly 
%   sampled random walk.
%   ireg_time_vector: A 'number_of_time_steps x 1' vector of time 
%   corresponding to 'ireg_random_walk'.
%
% DEPENDENCIES:
%   fcn_AVAR_checkInputsToFunctions
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_synthesizeIrregularRandomWalk.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeIrregularRandomWalk
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeIrregularRandomWalk
%   % * Plotting calls name their figure and axes; the plot is unchanged
%   % * New options by name, Seed and FigNum. Calls without them give the
%   %   % same numbers as before
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

arguments
    random_walk_coefficient
    sampling_frequency
    number_of_time_steps
    synthesis_method
    upsampling_factor
    ireg_time_vector
    fig_num = []        % the figure number in its old place, for existing callers
    options.Seed = []   % for the same random numbers at every call
    options.FigNum = []
end

%% Debugging and Input checks

% The figure number can come in two ways; use the one that was given
if ~isempty(options.FigNum)
    if ~isempty(fig_num)
        error('AVAR:synthesizeIrregularRandomWalk:figNumTwice', ...
            'The figure number is given twice, by name and as the last input. Give it once.');
    end % NOTE: END IF statement '~isempty(fig_num)'
    fig_num = options.FigNum;
end % NOTE: END IF statement '~isempty(options.FigNum)'

% Check if flag_max_speed set. This occurs if the figure number is -1,
% which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
flag_do_debug  = 0; % The default. This runs code with no plotting
if isequal(fig_num,-1)
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_AVAR_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
    MATLABFLAG_AVAR_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
    if ~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)
        flag_do_debug = str2double(MATLABFLAG_AVAR_FLAG_DO_DEBUG);
        flag_check_inputs = str2double(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS);
    end % NOTE: END IF statment '~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)'
end % NOTE: END IF statment 'isequal(fig_num,-1)'

if 1==flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statment 'flag_do_debug'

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
if (0==flag_max_speed && 1==flag_check_inputs)
    % Check the 'Seed' option
    if ~isempty(options.Seed) && ~(isnumeric(options.Seed) && ...
            isscalar(options.Seed) && isreal(options.Seed) && ...
            options.Seed>=0 && options.Seed<2^32 && options.Seed==floor(options.Seed))
        error('AVAR:synthesizeIrregularRandomWalk:badSeed', ...
            'The Seed must be one whole number, from 0 to 4294967295.');
    end % NOTE: END IF statement '~isempty(options.Seed)'
    
    % Check the 'random_walk_coefficient' input
    fcn_DebugTools_checkInputsToFunctions(random_walk_coefficient,'strictlypositive_1column_of_numbers',1)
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
if (0==flag_max_speed && ~isempty(fig_num))
    flag_do_plots = 1;
end % NOTE: END IF statement '(0==flag_max_speed && ~isempty(fig_num))'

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
% Synthesize irregularly sampled Random Walk
% The random numbers: from MATLAB's own stream, or, with a seed, from a
% stream made only for this call
if isempty(options.Seed)
    random_stream = RandStream.getGlobalStream;
else
    random_stream = RandStream('mt19937ar','Seed',double(options.Seed));
end % NOTE: END IF statement 'isempty(options.Seed)'

power_spectral_density = random_walk_coefficient^2;
mean_white_noise = 0; % default value
if strcmp(synthesis_method,'missing_data')
    %% Derived parameters
    % actual length of random walk synthesized
    actual_number_of_time_steps = ceil(upsampling_factor*number_of_time_steps-...
                                  upsampling_factor+1);
    % actual frequency at which random walk is synthesized
    actual_frequency     = upsampling_factor*sampling_frequency;
    % variance of white noise
    variance_white_noise = power_spectral_density*actual_frequency;
    sampling_interval    = 1/actual_frequency; % [seconds]
    
    %% Noise synthesis: Random Walk
    % white noise in measurement rate
    white_noise = mean_white_noise + sqrt(variance_white_noise)*randn(random_stream,actual_number_of_time_steps,1);
    random_walk = cumsum(white_noise*sampling_interval); % random walk
    
    if isempty(ireg_time_vector)
        indices_of_irregularly_sampled_data = ...
            sort(randperm(random_stream,actual_number_of_time_steps,number_of_time_steps))';
        % time at which data is sampled
        ireg_time_vector = sampling_interval*(indices_of_irregularly_sampled_data-1);
    else
        indices_of_irregularly_sampled_data = ...
            round(actual_frequency*ireg_time_vector)+1;
    end % NOTE: END IF statement 'isempty(ireg_time_vector)'
    % irregularly sampled random walk
    ireg_random_walk = random_walk(indices_of_irregularly_sampled_data);
    
elseif strcmp(synthesis_method,'nonuniform_timestamp')
    %% Derived parameters
    variance_white_noise = power_spectral_density*sampling_frequency;
    sampling_interval    = 1/sampling_frequency;
    
    %% Noise synthesis: Random Walk
    white_noise = mean_white_noise + sqrt(variance_white_noise)*randn(random_stream,number_of_time_steps,1); % white noise
    ireg_random_walk = cumsum(white_noise*sampling_interval); % random walk
    if isempty(ireg_time_vector)
        ireg_time_vector = sampling_interval*(number_of_time_steps-1)*sort(rand(random_stream,number_of_time_steps,1));
    end % NOTE: END IF statement 'isempty(ireg_time_vector)'
end % NOTE: END IF statement 'strcmp(synthesis_method,'missing_data')'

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
if flag_do_plots
    mag_lb = min(ireg_random_walk);
    mag_ub = max(ireg_random_walk);
    mag_range = mag_ub-mag_lb;
    
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 400; right = 100; bottom = 200;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = axes(plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,ireg_time_vector,ireg_random_walk,'b','Linewidth',1.2)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Measurement $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Time $[s]$','Interpreter','latex','FontSize',18)
    xlim(plotAxes,[ireg_time_vector(1) ireg_time_vector(end)])
    ylim(plotAxes,[mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
