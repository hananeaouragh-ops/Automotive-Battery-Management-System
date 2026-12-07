function build_bms_model()
% Generates a new Simulink model from the original MATLAB controller.
% Requires MATLAB, Simulink and MATLAB Function block support.
root = fileparts(mfilename('fullpath'));
mdl = 'automotive_bms_demo';
out = fullfile(root,[mdl '.slx']);
if bdIsLoaded(mdl) || exist(out,'file')
    error('Model already exists. Close or rename it before generating again.');
end
new_system(mdl);
open_system(mdl);
set_param(mdl,'Solver','FixedStepDiscrete','FixedStep','1','StopTime','120');
inputs = {'Current_A','Vmin_V','Vmax_V','Temperature_C'};
values = {'20','3.5','3.8','25'};
for k=1:4
    y=65+65*k;
    add_block('simulink/Sources/Constant',[mdl '/' inputs{k}], ...
        'Value',values{k},'SampleTime','1','Position',[30 y 100 y+30]);
end
add_block('simulink/Discrete/Unit Delay',[mdl '/SOC memory'], ...
    'InitialCondition','80','SampleTime','1','Position',[150 45 200 85]);
add_block('simulink/User-Defined Functions/MATLAB Function',[mdl '/BMS logic'], ...
    'Position',[300 50 490 360]);
rt=sfroot;
chart=rt.find('-isa','Stateflow.EMChart','Path',[mdl '/BMS logic']);
chart.Script=fileread(fullfile(root,'bms_step.m'));
add_line(mdl,'SOC memory/1','BMS logic/1','autorouting','on');
for k=1:4
    add_line(mdl,[inputs{k} '/1'],sprintf('BMS logic/%d',k+1),'autorouting','on');
end
add_line(mdl,'BMS logic/1','SOC memory/1','autorouting','on');
outputs={'SOC_percent','Charge_enable','Discharge_enable','Fault_code'};
for k=1:4
    y=45+75*k;
    add_block('simulink/Sinks/To Workspace',[mdl '/' outputs{k}], ...
        'VariableName',outputs{k},'SaveFormat','Timeseries','Position',[600 y 745 y+30]);
    add_line(mdl,sprintf('BMS logic/%d',k),[outputs{k} '/1'],'autorouting','on');
end
save_system(mdl,out);
fprintf('Generated %s\n',out);
end
