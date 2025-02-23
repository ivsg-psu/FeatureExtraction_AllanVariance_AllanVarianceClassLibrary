%%%%%%%%%%%%% script_test_nullHypothesis_FvsChiDistribution.m %%%%%%%%%%%%%
%% Purpose:
%   The purpose of this script is to test null-hypothesis in using F and 
%   Chi distribution to detect change in Allan VARiance of white noise 
%   added to random walk.
% 
% Author:  Satya Prasad
% Updated: 2025/02/23

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%%%%%%%%%%%%%%%%% Synthesize the signal %%%%%%%%%%%%%%%%%
%% Define constants and other parameters
rng('default') % set random seeds
power_spectral_density  = 0.0025;
random_walk_coefficient = 0.4;
multiplication_factor   = 1;
sampling_frequency      = 100;
dof_noise_type          = 'rw';%'wn';
number_of_iterations    = 10000;
number_of_dataLengths   = 7;
% '0': no change, '1': white noise is changing, '2': random walk is changing
flag_case = 0;

% List of confidence coefficients
list_of_confidence_coefficient   = (0.5:0.02:0.98)';
number_of_confidence_coefficient = numel(list_of_confidence_coefficient);

% Initialize variables to store percentage of successful null hypothesis
perc_change_detectionF   = NaN(number_of_confidence_coefficient,number_of_dataLengths);
perc_change_detectionChi = NaN(number_of_confidence_coefficient,number_of_dataLengths);
for index_dataLength = 1:number_of_dataLengths
    number_of_time_steps = 2^(2*index_dataLength+3); % length of the signal
    true_change_index    = number_of_time_steps/2+1; % index where change is happening
    list_of_correlation_intervals = 2.^(0:2*index_dataLength-1)';
    
    for index_confCoeff = 1:number_of_confidence_coefficient
        confidence_coefficient  = list_of_confidence_coefficient(index_confCoeff);
        vec_change_detectionF   = zeros(number_of_iterations,1);
        vec_change_detectionChi = zeros(number_of_iterations,1);
        
        for index_iter = 1:number_of_iterations
            %% Test signal synthesis: White Noise and Random Walk
            if 0==flag_case
                % Synthesize white noise
                white_noise = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                    sampling_frequency,number_of_time_steps);
                % Synthesize random walk
                random_walk = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                    sampling_frequency,number_of_time_steps);
                test_signal = white_noise+random_walk;
            elseif 1==flag_case
                % Synthesize white noise
                white_noise_one = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                    sampling_frequency,true_change_index-1);
                white_noise_two = fcn_AVAR_generateWhiteNoise(multiplication_factor*power_spectral_density,...
                    sampling_frequency,number_of_time_steps-true_change_index+1);
                % Synthesize random walk
                random_walk     = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                    sampling_frequency,number_of_time_steps);
                test_signal     = [white_noise_one; white_noise_two]+random_walk;
            elseif 2==flag_case
                % Synthesize white noise
                white_noise     = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                    sampling_frequency,number_of_time_steps);
                % Synthesize random walk
                random_walk_one = fcn_AVAR_generateRandomWalk(random_walk_coefficient,...
                    sampling_frequency,true_change_index-1);
                random_walk_two = fcn_AVAR_generateRandomWalk(multiplication_factor*random_walk_coefficient,...
                    sampling_frequency,number_of_time_steps-true_change_index+1);
                test_signal     = white_noise+[random_walk_one; random_walk_two];
            end % NOTE: END IF statement 'flag_case'
            
            %%%%%%%%%%%%%%%%% Test the hypothesis %%%%%%%%%%%%%%%%%
            %% Estimate Allan variance and its degrees of freedom
            avar_test_signal_one = ...
                fcn_AVAR_favar([test_signal(1:true_change_index-1); 0],...
                list_of_correlation_intervals);
            dof_test_signal_one = ...
                fcn_AVAR_empiricalDOFofAVARofNoise(list_of_correlation_intervals,...
                true_change_index,dof_noise_type);
            
            avar_test_signal_two = ...
                fcn_AVAR_favar([test_signal(true_change_index:end); 0],...
                list_of_correlation_intervals);
            dof_test_signal_two = ...
                fcn_AVAR_empiricalDOFofAVARofNoise(list_of_correlation_intervals,...
                number_of_time_steps-true_change_index+2,dof_noise_type);
            
            %% Detect change using F distribution
            flag_change_detectionF = ...
                fcn_AVAR_CDwithFdistribution(avar_test_signal_one,dof_test_signal_one,...
                avar_test_signal_two,dof_test_signal_two,confidence_coefficient);
            if ((1==multiplication_factor) && (0==flag_change_detectionF)) || ...
                    ((1~=multiplication_factor) && (1==flag_change_detectionF))
                vec_change_detectionF(index_iter) = 1;
            end % NOTE: END IF statement
            
            %% Detect change using Chi distribution
            flag_change_detectionChi = ...
                fcn_AVAR_CDwithChidistribution(avar_test_signal_one,dof_test_signal_one,...
                avar_test_signal_two,dof_test_signal_two,confidence_coefficient);
            if ((1==multiplication_factor) && (0==flag_change_detectionChi)) || ...
                    ((1~=multiplication_factor) && (1==flag_change_detectionChi))
                vec_change_detectionChi(index_iter) = 1;
            end % NOTE: END IF statement
        end % NOTE: END for loop 'number_of_iterations'
        perc_change_detectionF(index_confCoeff,index_dataLength)   = mean(vec_change_detectionF);
        perc_change_detectionChi(index_confCoeff,index_dataLength) = mean(vec_change_detectionChi);
    end % NOTE: END FOR loop 'number_of_confidence_coefficient'
end % NOTE: END FOR loop 'number_of_dataLengths'

%% Plot the results
default_color_map = jet(256);
jet_map     = default_color_map(1:floor(256/number_of_dataLengths):256,:);
legend_cell = cell(number_of_dataLengths+1,1);
figure(12345)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_confidence_coefficient,list_of_confidence_coefficient,'k','Linewidth',1.2)
legend_cell{1} = "Reference";
for index_dataLength = 1:number_of_dataLengths
    plot(list_of_confidence_coefficient,perc_change_detectionChi(:,index_dataLength),...
        'Color',jet_map(index_dataLength,:),'Linewidth',1.2)
    legend_cell{index_dataLength+1} = strcat("N = ", num2str(2^(2*index_dataLength+2)));
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)

figure(12346)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_confidence_coefficient,list_of_confidence_coefficient,'k','Linewidth',1.2)
for index_dataLength = 1:number_of_dataLengths
    plot(list_of_confidence_coefficient,perc_change_detectionF(:,index_dataLength),...
        'Color',jet_map(index_dataLength,:),'Linewidth',1.2)
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)
