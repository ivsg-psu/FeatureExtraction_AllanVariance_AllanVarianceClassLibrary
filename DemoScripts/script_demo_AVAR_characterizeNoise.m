%% script_demo_AVAR_characterizeNoise
% Demo: find how much white noise and how much random walk a measured
% signal holds, then synthesize a new signal with the same noise.
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_AVAR from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_AVAR_characterizeNoise
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 4; script_demo_AVAR_characterizeNoise
%
% It shows its work as panels in one figure, played by
% fcn_AVAR_demoPanels. The analysis is the one script_demo_AVAR ran before
% template v1.10, written by Satya Prasad, with the same data and results.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.2 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script, from the demo code of script_demo_AVAR
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Template v1.11: solid lines only, and axis labels as "Time [s]". The
%   % unit of the sample data is not recorded, so it is written "unit"

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2.5; % how long each panel shows while playing

%% Check that this repo is set up
if ~exist('fcn_AVAR_favar','file') || ~exist('fcn_AVAR_demoPanels','file')
	error('Run script_demo_AVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: find the noise in a measured signal, and make more of it', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The measured signal: fields time [s] and noise
loadedData        = load('sample_data.mat');
timeValues        = loadedData.sample_data.time(:);
measuredSignal    = loadedData.sample_data.noise(:);
numTimeSteps      = numel(timeValues);
samplingFrequency = 1/mean(diff(timeValues)); % [Hz]

% Its Allan variance. The fast algorithm needs 2^p+1 points, and intervals
% that double: 1, 2, 4, ... samples
p = floor(log2(numTimeSteps-1));
listOfIntervals = 2.^(0:p-3)';                       % [samples]
listOfTimes     = listOfIntervals/samplingFrequency; % [s]
allanVariance   = fcn_AVAR_favar(measuredSignal(1:2^p+1), listOfIntervals);

% The two noise coefficients. White noise makes the Allan variance fall as
% 1/time; a random walk makes it rise in proportion to time.
whiteNoisePSD         = fcn_AVAR_characterizeWhiteNoise(allanVariance, listOfTimes);
randomWalkCoefficient = fcn_AVAR_characterizeRateRandomWalk(allanVariance, listOfTimes);

% The Allan variance that these two coefficients predict
avarWhiteNoise = fcn_AVAR_avarWhiteNoise(whiteNoisePSD, listOfTimes);
avarRandomWalk = fcn_AVAR_avarRandomWalk(randomWalkCoefficient, listOfTimes);

% A new signal with the same noise. The random numbers are the same at every
% run, and the user's own random numbers are left as they were.
savedRandomState = rng;
rng(1);
syntheticSignal = fcn_AVAR_synthesizeRandomWalk(randomWalkCoefficient, samplingFrequency, numTimeSteps) + ...
	fcn_AVAR_synthesizeWhiteNoise(whiteNoisePSD, samplingFrequency, numTimeSteps);
rng(savedRandomState);
syntheticAvar = fcn_AVAR_favar(syntheticSignal(1:2^p+1), listOfIntervals);

% What the drawing function needs, in one structure
sceneData.TimeValues      = timeValues;
sceneData.MeasuredSignal  = measuredSignal;
sceneData.SyntheticSignal = syntheticSignal;
sceneData.ListOfTimes     = listOfTimes;
sceneData.AllanVariance   = allanVariance;
sceneData.AvarWhiteNoise  = avarWhiteNoise;
sceneData.AvarRandomWalk  = avarRandomWalk;
sceneData.SyntheticAvar   = syntheticAvar;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): how much of this signal''s noise is white noise, and how much is random walk?'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): %.0f samples, %.0f per second. White noise is the fuzz; a random walk is the slow wander.', ...
	numTimeSteps, samplingFrequency)}, 1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the Allan variance: how much the average changes from one stretch of time to the next'; ...
	'It falls while averaging removes white noise, then rises when the random walk takes over.'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the falling part gives the white noise, %.4f unit^2 s; the rising part the random walk, %.4f unit/sqrt(s)', ...
	whiteNoisePSD, randomWalkCoefficient)}, 1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the two together predict the whole curve'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6: a new signal made from the two coefficients. Its wander differs: it is random, with the same statistics.'}, ...
	1, secondsPerStep, drawStage(6)); ...
	fcn_INTERNAL_makePanel({'Panel 7 (summary): two numbers describe the noise: the new signal has nearly the same Allan variance.'; ...
	'Notice: the curves differ most at long times, where only a few stretches fit in the data.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(7))];

%% Play the panels
fcn_AVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_AVAR_characterizeNoise', StartPanel=startPanel);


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
% Draws one stage into cleared axes: 1 the goal, 2 the signal, 3 its Allan
% variance, 4 the two noises, 5 their sum, 6 the new signal, 7 its Allan
% variance beside the measured one
stepLines = {};
grid(demoAxes,'on');
colorMeasured  = [0.45 0.65 0.95]; % light, and drawn wide where another line lies on it
colorSynthetic = [0.8 0.2 0.1];

% Stages 1, 2 and 6 show signals against time
if any(stage==[1 2 6])
	xlabel(demoAxes,'Time [s]');
	ylabel(demoAxes,'Signal [unit]');
	bothSignals = [sceneData.MeasuredSignal; sceneData.SyntheticSignal];
	xlim(demoAxes, sceneData.TimeValues([1 end])');
	ylim(demoAxes, [min(bothSignals) max(bothSignals)]);
	if stage>=2
		plot(demoAxes, sceneData.TimeValues, sceneData.MeasuredSignal, '-', 'Color', colorMeasured, ...
			'DisplayName', 'Measured signal');
	end
	if 6==stage
		plot(demoAxes, sceneData.TimeValues, sceneData.SyntheticSignal, '-', 'Color', colorSynthetic, ...
			'DisplayName', 'New signal');
	end
	if stage>=2
		legend(demoAxes);
	end
	return
end

% The other stages show Allan variances against correlation time
set(demoAxes,'XScale','log','YScale','log','XMinorGrid','off','YMinorGrid','off'); % the minor grid is dotted
xlabel(demoAxes,'Correlation time: length of each stretch [s]');
ylabel(demoAxes,'Allan variance [unit^2]');
xlim(demoAxes, [sceneData.ListOfTimes(1)/1.5 sceneData.ListOfTimes(end)*1.5]);
ylim(demoAxes, [min(sceneData.AllanVariance)/4 max(sceneData.AllanVariance)*4]);
plot(demoAxes, sceneData.ListOfTimes, sceneData.AllanVariance, 'o-', 'Color', colorMeasured, 'LineWidth', 5, ...
	'MarkerFaceColor', colorMeasured, 'DisplayName', 'Measured signal');
if any(stage==[4 5])
	plot(demoAxes, sceneData.ListOfTimes, sceneData.AvarWhiteNoise, '-', 'Color', [0.1 0.6 0.3], 'LineWidth', 2, ...
		'DisplayName', 'White noise alone');
	plot(demoAxes, sceneData.ListOfTimes, sceneData.AvarRandomWalk, '-', 'Color', [0.9 0.5 0], 'LineWidth', 2, ...
		'DisplayName', 'Random walk alone');
end
if 5==stage
	plot(demoAxes, sceneData.ListOfTimes, sceneData.AvarWhiteNoise+sceneData.AvarRandomWalk, 'k-', 'LineWidth', 1.5, ...
		'DisplayName', 'Both together');
end
if 7==stage
	plot(demoAxes, sceneData.ListOfTimes, sceneData.SyntheticAvar, 's-', 'Color', colorSynthetic, 'LineWidth', 1.5, ...
		'DisplayName', 'New signal');
end
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
