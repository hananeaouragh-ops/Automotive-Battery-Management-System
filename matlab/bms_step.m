function [soc_next, charge_enable, discharge_enable, fault_code] = bms_step(soc, current_A, v_min_V, v_max_V, temp_C)
%#codegen
% Educational 1-second supervisory step. Positive current = discharge.
% All limits are illustrative; not production battery safety settings.
capacity_Ah = 50;
dt_s = 1;
fault_code = uint8(0);
soc_next = soc;
charge_enable = false;
discharge_enable = false;
if ~isfinite(soc) || soc < 0 || soc > 100 || ...
        ~isfinite(current_A) || ~isfinite(v_min_V) || ...
        ~isfinite(v_max_V) || ~isfinite(temp_C) || ...
        v_min_V < 0 || v_min_V > v_max_V
    fault_code = uint8(16);
    return;
end
soc_next = min(100, max(0, soc - 100*current_A*dt_s/(3600*capacity_Ah)));
if v_min_V <= 2.8
    fault_code = bitor(fault_code,uint8(1));
end
if v_max_V >= 4.2
    fault_code = bitor(fault_code,uint8(2));
end
if temp_C >= 50 || temp_C <= 0
    fault_code = bitor(fault_code,uint8(4));
end
if abs(current_A) > 100
    fault_code = bitor(fault_code,uint8(8));
end
common_ok = bitand(fault_code,uint8(28)) == 0;
charge_enable = common_ok && bitand(fault_code,uint8(2)) == 0 && soc_next < 100;
discharge_enable = common_ok && bitand(fault_code,uint8(1)) == 0 && soc_next > 0;
end
