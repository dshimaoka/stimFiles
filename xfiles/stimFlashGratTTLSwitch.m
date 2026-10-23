function SS = stimFlashGratTTLSwitch(myScreenInfo,Pars)
% stimTTLOutput rectanglar wave (AO0) of a DMD pattern (ptnIdx) 
% SS = stimFlashGratTTLSwitch(myScreenInfo,Pars) returns an object SS of type ScreenStim
%
% 2025-04 created from stimTTLWaveOutput

%% 

if nargin < 1
    error('Must at least specify myScreenInfo');
end

if nargin < 2
    Pars = [];
end

%% The parameters and their definition

pp = cell(1,1);
pp{1}  = {'dur',       'Stimulus duration (s*10)',          100,1,600};
pp{2}  = {'tf',   'Temporal frequency (Hz*10)',   10,   1,   200};
pp{3}  = {'sf',   'Spatial frequency (cpd*100)',  5,    0,   1000};
pp{4}  = {'c',    'Contrast (%)'                  50,  -100, 100};
pp{5}  = {'ori',  'Orientation (deg)',            45,   0,   360};
pp{6}  = {'dim1',  'Diameter (deg*10)'             100,  1,   500};
pp{7}  = {'dim2',  'Diameter (deg*10)'             250,  1,   500};
pp{8}  = {'x',    'Focus position, x (deg*10)',   0,   -900, 900};
pp{9}  = {'y',    'Focus position, y (deg*10)',   0,   -300, 300};
pp{10} = {'ton',   'onset time(ms)',               2000,  1,   6000};
pp{11} = {'toff',  'offset time(ms)',              3000, 1,   6000};
pp{12} = {'shape', 'shape (0 = circle; 1 = rect)', 0,    0,   1};

pp{13} = {'nPtn', 'Total number of patterns',1,1,100000};
pp{14} = {'ptnIdx', 'Pattern ID',1,1,100000};
%Rectanglar Wave AO0
pp{15}  = {'WaveAmp',   'Amplitude of wave (mV*1000)',    100, 0, 5000};
pp{16}  = {'WaveStart', 'Time of wave onset (ms)',        2000,100,6000}; %MUST IMPOSE SOME TIME TO ALLOW PTN SWITCHING
pp{17}  = {'WaveStop', 'Time of wave offset (ms)',        4000,0,6000};
pp{18}  = {'WaveFreq',  'Frequency (Hz*10)',             4400,0,20000};
pp{19}  = {'WaveDurOn',     'Duration of on period (ms)',   20,0,1000};
% pp{20}  = {'trigtype',   'Manual(1), HwDigital(2), Immediate(3)',   1, 1, 3};

x = XFile('stimFlashGratTTLSwitch',pp);
% x.Write; % call this ONCE: it writes the .x file

margin = 1; %number of blank frames before/after TTL switching ... could be just 0?

%% Parse the parameters

if isempty(Pars)
    Pars = x.ParDefaults;
end

Pars1 = Pars(1:12);
Pars2 =  [Pars(1); Pars(13:19)];

myScreenStim1 = ScreenStim.Make( myScreenInfo,'stimTTLSwitch',Pars2 );
myScreenStim2 = ScreenStim.Make( myScreenInfo,'stimFlashedGrat',Pars1 );

SS = Merge( myScreenInfo, myScreenStim1, myScreenStim2);
SS.Type = x.Name;
SS.Parameters = Pars;

return