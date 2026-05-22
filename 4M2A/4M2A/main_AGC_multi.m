%% 多区域 AGC 特征值计算入口
clc;
clear;

case_AGC_multi;

[Phi, agc_info] = agc_transition_matrix(agc);
eig_sim = eig(Phi);

fprintf('区域数量: %d\n', numel(agc.areas));
fprintf('增广状态维度: %d\n', size(Phi, 1));
fprintf('最大特征值模: %.8g\n', max(abs(eig_sim)));

plot_base;
