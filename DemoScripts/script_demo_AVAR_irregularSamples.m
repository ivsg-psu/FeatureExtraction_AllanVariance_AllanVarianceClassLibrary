%% script_demo_AVAR_irregularSamples
% Demo: the Allan variance of samples taken at uneven times.
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_AVAR from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_AVAR_irregularSamples
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_AVAR_irregularSamples
%
% It shows its work as panels in one figure, played by
% fcn_AVAR_demoPanels.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.2 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Template v1.11: solid lines only, axis labels as "Time [s]"; the signal is in volts

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep    = 2.5;    % how long each panel shows while playing
samplingFrequency = 20;     % samples per second, on average [Hz]
numTimeSteps      = 2^11+1; % time steps, and samples
secondsShown      = 1;      % how much of the signal panels 2 to 4 show [s]

%% Check that this repo is set up
if ~exist('fcn_AVAR_favarI','file') || ~exist('fcn_AVAR_demoPanels','file')
	error('Run script_demo_AVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: Allan variance of samples taken at uneven times', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A random walk, 0.025 V/sqrt(s), seen at random times. The random numbers are the same at
% every run, and the user's own random numbers are left as they were.
savedRandomState = rng;
rng(1);
[sampleValues, sampleTimes] = fcn_AVAR_synthesizeIrregularRandomWalk(0.025, ...
	samplingFrequency, numTimeSteps, 'missing_data', 25, []);
rng(savedRandomState);

% Sort the samples into equal time steps. Each step gets the mean of its
% samples and a weight, the number of samples in it.
timeStep = 1/samplingFrequency; % [s]
lastTime = (numTimeSteps-1)*timeStep;
[stepMeans, stepWeights] = fcn_AVAR_irregular2regularWeightedData(sampleValues, ...
	sampleTimes, timeStep, 0, lastTime);
percentEmpty = 100*mean(0==stepWeights);

% The Allan variance: fast, from the steps and weights; and the standard
% way, straight from the uneven samples
listOfIntervals = 2.^(0:8)';                % [samples]
listOfTimes     = listOfIntervals*timeStep; % [s]
fastAvar     = fcn_AVAR_favarI(stepMeans, stepWeights, listOfIntervals);
standardAvar = fcn_AVAR_avarI(sampleValues, sampleTimes, listOfTimes, timeStep, 0, lastTime);
largestDifference = max(abs(fastAvar-standardAvar)./standardAvar);

% What the drawing function needs, in one structure: the samples and steps
% in the first part of the signal, and the two curves
isShown = sampleTimes<secondsShown;
numStepsShown = round(secondsShown/timeStep);
sceneData.SecondsShown = secondsShown;
sceneData.SampleTimes  = sampleTimes(isShown);
sceneData.SampleValues = sampleValues(isShown);
sceneData.TimeStep     = timeStep;
sceneData.StepMeans    = stepMeans(1:numStepsShown);
sceneData.StepWeights  = stepWeights(1:numStepsShown);
sceneData.ListOfTimes  = listOfTimes;
sceneData.FastAvar     = fastAvar;
sceneData.StandardAvar = standardAvar;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): the Allan variance compares stretches of equal time, but these samples come at uneven times'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a random walk, sampled about %.0f times per second at random moments (first %.0f s shown)', ...
	samplingFrequency, secondsShown)}, 1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: cut time into equal steps of %.2f s and count the samples in each: that count is the step''s weight', timeStep); ...
	sprintf('In the whole signal, %.0f%% of the steps are empty.', percentEmpty)}, 1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: each step gets the mean of its samples; an empty step gets weight 0, so it does not count'}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the fast algorithm for weighted data matches the standard one for uneven samples'; ...
	sprintf('The largest difference is %.0e of the value.', largestDifference)}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): sort uneven samples into steps, keep the counts as weights, then use fcn_AVAR_favarI.'; ...
	'Notice: the curve rises with time, as a random walk''s must; empty steps did no harm.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_AVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_AVAR_irregularSamples', StartPanel=startPanel);


%% Functions follow

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_AVAR_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws one stage into cleared axes: 1 the goal, 2 the uneven samples, 3 the
% time steps and their counts, 4 the mean of each step, 5 the two curves
stepLines = {};

if 5==stage
	grid(demoAxes,'on');
	set(demoAxes,'XScale','log','YScale','log','XMinorGrid','off','YMinorGrid','off'); % the minor grid is dotted
	xlabel(demoAxes,'Correlation time: length of each stretch [s]');
	ylabel(demoAxes,'Allan variance [V^2]');
	xlim(demoAxes, [sceneData.ListOfTimes(1)/1.5 sceneData.ListOfTimes(end)*1.5]);
	ylim(demoAxes, [min(sceneData.StandardAvar)/2 max(sceneData.StandardAvar)*2]);
	plot(demoAxes, sceneData.ListOfTimes, sceneData.StandardAvar, 'o-', 'Color', [0.2 0.4 0.8], 'LineWidth', 2, ...
		'MarkerSize', 11, 'DisplayName', 'Standard, from the uneven samples');
	plot(demoAxes, sceneData.ListOfTimes, sceneData.FastAvar, 'x', 'Color', [0.8 0.2 0.1], 'LineWidth', 2, ...
		'MarkerSize', 11, 'DisplayName', 'Fast, from steps and weights');
	legend(demoAxes);
	return
end

% Stages 1 to 4 show the first part of the signal
spanOfValues = max(sceneData.SampleValues)-min(sceneData.SampleValues);
lowLimit  = min(sceneData.SampleValues)-0.1*spanOfValues;
highLimit = max(sceneData.SampleValues)+0.25*spanOfValues; % room for the counts
xlabel(demoAxes,'Time [s]');
ylabel(demoAxes,'Signal [V]');
xlim(demoAxes, [0 sceneData.SecondsShown]);
ylim(demoAxes, [lowLimit highLimit]);
stepStarts = sceneData.TimeStep*(0:numel(sceneData.StepWeights)-1)';

if stage>=3
	% Empty steps are shaded; every step shows its count at the top
	for ithStep = 1:numel(stepStarts)
		if 0==sceneData.StepWeights(ithStep)
			patch(demoAxes, stepStarts(ithStep)+[0 1 1 0]*sceneData.TimeStep, [lowLimit lowLimit highLimit highLimit], ...
				[0.85 0.85 0.85], 'EdgeColor', 'none', 'HandleVisibility', 'off');
		end
		text(demoAxes, stepStarts(ithStep)+sceneData.TimeStep/2, highLimit-0.08*spanOfValues, ...
			sprintf('%.0f', sceneData.StepWeights(ithStep)), 'HorizontalAlignment', 'center');
	end
	xline(demoAxes, stepStarts(2:end), '-', 'Color', [0.8 0.8 0.8], 'HandleVisibility', 'off');
end
if stage>=2
	plot(demoAxes, sceneData.SampleTimes, sceneData.SampleValues, '.', 'Color', [0.2 0.4 0.8], 'MarkerSize', 16, ...
		'DisplayName', 'Samples');
end
if 4==stage
	isFull = sceneData.StepWeights>0;
	plot(demoAxes, [stepStarts(isFull) stepStarts(isFull)+sceneData.TimeStep]', ...
		[sceneData.StepMeans(isFull) sceneData.StepMeans(isFull)]', '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 3, ...
		'HandleVisibility', 'off');
	plot(demoAxes, NaN, NaN, '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 3, 'DisplayName', 'Mean of each step');
end
if stage>=2
	legend(demoAxes);
end
end % Ends fcn_INTERNAL_drawScene
