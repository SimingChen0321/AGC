clc
clear
case_Area2;
KP_A  = 0.29;       KP_B  = 0.29;
KI_A  = 0.26;       KI_B  = 0.26;
% KP_A  = 0.152; 
% KI_A  = 0.305; 
% Sample_A   = 6;
% Start_A    = 0;
% Start_B    = 1;
model_Area2;
solve_Area2;
plot_base;