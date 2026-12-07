function test_bms()
% Run from MATLAB: addpath('matlab'); test_bms
tol = 1e-10;
[s,c,d,f] = bms_step(50,0,3.5,3.8,25);
assert(s==50 && c && d && f==0,'Normal operation');
[s,c,d,f] = bms_step(50,50,3.5,3.8,25);
assert(abs(s-(50-100/3600))<tol && c && d && f==0,'Discharge');
[s,~,~,f] = bms_step(50,-50,3.5,3.8,25);
assert(abs(s-(50+100/3600))<tol && f==0,'Charge');
[~,c,d,f] = bms_step(50,0,2.8,3.8,25);
assert(c && ~d && f==1,'Undervoltage');
[~,c,d,f] = bms_step(50,0,3.5,4.2,25);
assert(~c && d && f==2,'Overvoltage');
[~,c,d,f] = bms_step(50,0,3.5,3.8,50);
assert(~c && ~d && f==4,'Temperature threshold');
[~,c,d,f] = bms_step(50,101,3.5,3.8,25);
assert(~c && ~d && f==8,'Overcurrent');
[~,c,d,f] = bms_step(50,0,NaN,3.8,25);
assert(~c && ~d && f==16,'Invalid sensor');
[~,c,d,f] = bms_step(50,0,2.8,4.2,50);
assert(~c && ~d && f==7,'Combined faults');
[s,c,d,~] = bms_step(0.001,50,3.5,3.8,25);
assert(s==0 && c && ~d,'SOC lower limit');
[s,c,d,~] = bms_step(99.999,-50,3.5,3.8,25);
assert(s==100 && ~c && d,'SOC upper limit');
[s,c,d,f] = bms_step(50,0,4.0,3.8,25);
assert(s==50 && ~c && ~d && f==16,'Invalid voltage order');
fprintf('PASS: 12 BMS unit scenarios.\n');
end
