%%%%%%%%%%%%% script_plot_nullHypothesis_FvsChiDistribution.m %%%%%%%%%%%%%
%% Purpose:
%   The purpose of this script is to plot null-hypothesis in using F and 
%   Chi distribution to detect change in Allan VARiance of white noise 
%   added to random walk.
% 
% Author:  Satya Prasad
% Updated: 2025/02/23

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Add path to dependenies
addpath('..\Datafiles');

%% Plot the results with WN DOF
load("20250223_dofWN_NullHypothesis.mat");
number_of_dataLengths = numel(data.dataLength);
jet_map     = {'r','g','#FF8800','b','y','#7E2F8E','c'};
legend_cell = cell(number_of_dataLengths+1,1);
figure(12345)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(data.list_of_confidence_coefficient,...
    data.list_of_confidence_coefficient,'k','Linewidth',1.2)
legend_cell{1} = "Reference";
for index_dataLength = 1:number_of_dataLengths
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionChi(:,index_dataLength),...
        'Color',jet_map{index_dataLength},'Linewidth',1.2)
    legend_cell{index_dataLength+1} = strcat("N = ", num2str(data.dataLength(index_dataLength)));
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
plot(data.list_of_confidence_coefficient,...
    data.list_of_confidence_coefficient,'k','Linewidth',1.2)
for index_dataLength = 1:number_of_dataLengths
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionF(:,index_dataLength),...
        'Color',jet_map{index_dataLength},'Linewidth',1.2)
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)

jet_map     = {'r','g','#FF8800','b','y','#7E2F8E'};
legend_cell = cell(number_of_dataLengths,1);
figure(12347)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(data.list_of_confidence_coefficient,...
    data.list_of_confidence_coefficient,'k','Linewidth',1.2)
legend_cell{1} = "Reference";
for index_dataLength = number_of_dataLengths:-2:2
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionChi(:,index_dataLength),...
        'Color',jet_map{index_dataLength-2},'Linewidth',1.2)
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionF(:,index_dataLength),...
        '--','Color',jet_map{index_dataLength-1},'Linewidth',1.2)
    legend_cell{index_dataLength-1} = strcat("Chi-dist, N = ", num2str(data.dataLength(index_dataLength)));
    legend_cell{index_dataLength} = strcat("F-dist, N = ", num2str(data.dataLength(index_dataLength)));
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)

%% Plot the results with RW DOF
load("20250223_dofRW_NullHypothesis.mat");
number_of_dataLengths = numel(data.dataLength);
jet_map     = {'r','g','#FF8800','b','y','#7E2F8E','c'};
legend_cell = cell(number_of_dataLengths+1,1);
figure(12348)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(data.list_of_confidence_coefficient,...
    data.list_of_confidence_coefficient,'k','Linewidth',1.2)
legend_cell{1} = "Reference";
for index_dataLength = 1:number_of_dataLengths
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionChi(:,index_dataLength),...
        'Color',jet_map{index_dataLength},'Linewidth',1.2)
    legend_cell{index_dataLength+1} = strcat("N = ", num2str(data.dataLength(index_dataLength)));
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)

figure(12349)
clf
width = 540; height = 400; right = 100; bottom = 100;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(data.list_of_confidence_coefficient,...
    data.list_of_confidence_coefficient,'k','Linewidth',1.2)
for index_dataLength = 1:number_of_dataLengths
    plot(data.list_of_confidence_coefficient,...
        data.perc_change_detectionF(:,index_dataLength),...
        'Color',jet_map{index_dataLength},'Linewidth',1.2)
end % NOTE: END FOR loop 'number_of_dataLengths'
legend(legend_cell,'NumColumns',3,'Location','best','Interpreter','latex','FontSize',13)
set(gca,'Fontsize',13)
xlabel('Expected Confidence','Interpreter','latex','Fontsize',18)
ylabel('Estimated Confidence','Interpreter','latex','Fontsize',18)
