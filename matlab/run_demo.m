function run_demo()
% Illustrative current and sensor traces, not measurements.
t=(0:1200)';
I=20*ones(size(t)); I(t>=400 & t<700)=-15;
Vmin=3.5*ones(size(t)); Vmax=3.8*ones(size(t)); T=25*ones(size(t));
Vmin(t>=750 & t<850)=2.7;
Vmax(t>=900 & t<950)=4.25;
T(t>=1000 & t<1100)=55;
I(t>=1150 & t<1180)=110;
soc=zeros(size(t)); charge=false(size(t)); discharge=charge; faults=zeros(size(t),'uint8');
s=80;
for k=1:numel(t)
    [s,charge(k),discharge(k),faults(k)]=bms_step(s,I(k),Vmin(k),Vmax(k),T(k));
    soc(k)=s;
end
figure('Name','Automotive BMS demonstration');
subplot(4,1,1); plot(t,I); ylabel('Current (A)'); grid on;
subplot(4,1,2); plot(t,soc); ylabel('SOC (%)'); grid on;
subplot(4,1,3); stairs(t,double(charge)); hold on; stairs(t,double(discharge),'--'); 
ylabel('Enable'); legend('Charge','Discharge'); ylim([-0.1 1.1]); grid on;
subplot(4,1,4); stairs(t,double(faults)); ylabel('Fault code'); xlabel('Time (s)'); grid on;
end
