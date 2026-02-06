%% script_demo_AVAR.m
% This script tests demonstrates a use case of this repo, i.e., noise
% characterization and noise synthesis
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

%% Prepare the workspace
clearvars
close all
clc

%% Install dependencies
% Define a universal resource locator (URL) pointing to the repos of
% dependencies to install. Note that DebugTools is always installed
% automatically, first, even if not listed:
clear dependencyURLs dependencySubfolders
ith_repo = 0;

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/Errata_Tutorials_DebugTools.git';
dependencySubfolders{ith_repo} = {'Functions'};

%% Do we need to set up the work space?
if ~exist('flag_AVAR_Folders_Initialized','var')
    
    % Clear prior global variable flags
    clear global FLAG_*
    
    % Navigate to the Installer directory
    currentFolder = pwd;
    cd('Installer');
    % Create a function handle
    func_handle = @fcn_DebugTools_autoInstallRepos;
    
    % Return to the original directory
    cd(currentFolder);
    
    % Call the function to do the install
    func_handle(dependencyURLs, dependencySubfolders, (0), (-1));
    
    % Add this function's folders to the path
    this_project_folders = {...
        'Functions','Datafiles'};
    fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)
    
    flag_AVAR_Folders_Initialized = 1;
end
%%%%%%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the AVAR library!')

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% Step 1: Load data
load('sample_data.mat');

number_of_time_steps = numel(sample_data.time);
sampling_frequency   = 1/mean(diff(sample_data.time));

%% Step 2: Estimate AVAR of the data
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

allan_variance = fcn_AVAR_favar(sample_data.noise(1:2^p+1),list_of_correlation_intervals,12346);
der_allan_variance = fcn_AVAR_favar([diff(sample_data.noise(1:2^p+1))./diff(sample_data.time(1:2^p+1)); 0],...
    list_of_correlation_intervals,123466);

%% Step 3: Estimate Noise coefficients
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;

est_power_spectral_density = fcn_AVAR_characterizeWhiteNoise(allan_variance,...
    list_of_correlation_time); % estimate white noise coefficient
est_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(allan_variance,...
    list_of_correlation_time); % estimate random walk coefficient

fprintf('Estimated white noise coefficient is %d\n', est_power_spectral_density);
fprintf('Estimated random walk coefficient is %d\n', est_random_walk_coefficient);

%% Step 4: Compare AVAR from Step 2 against the AVAR from noise coeffs
avar_white_noise_property = fcn_AVAR_avarWhiteNoise(est_power_spectral_density,...
    list_of_correlation_time,12347);
avar_random_walk_property = fcn_AVAR_avarRandomWalk(est_random_walk_coefficient,...
    list_of_correlation_time,12348);
avar_property = avar_white_noise_property+avar_random_walk_property;

fcn_AVAR_plotCompareAvar('Property',avar_property,'Numerical',allan_variance,...
    list_of_correlation_time,12349); % Plot for AVAR

%% Step 5: Synthesize noise
syn_random_walk = fcn_AVAR_synthesizeRandomWalk(est_random_walk_coefficient,...
    sampling_frequency,number_of_time_steps); % synthesize random walk
syn_white_noise = fcn_AVAR_synthesizeWhiteNoise(est_power_spectral_density,...
    sampling_frequency,number_of_time_steps); % synthesize white noise
syn_noise_signal = syn_random_walk + syn_white_noise;

figure(12350)
clf
width = 540; height = 400; right = 100; bottom = 200;
set(gcf, 'position', [right, bottom, width, height])
ax1 = subplot(2,1,1);
hold on
grid on
plot(sample_data.time,syn_noise_signal)
set(gca,'FontSize',13)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',13)
title('Synthesized Signal','Interpreter','latex','FontSize',18)

ax2 = subplot(2,1,2);
hold on
grid on
set(gca,'FontSize',13)
plot(sample_data.time,sample_data.noise)
ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',13)
xlabel('Time $[s]$','Interpreter','latex','FontSize',13)
title('Sampled Signal','Interpreter','latex','FontSize',18)
linkaxes([ax1, ax2],'x')
xlim([sample_data.time(1) sample_data.time(end)])
