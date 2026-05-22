%% 多区域 AGC 中所有区域 KP/KI 的径向灵敏度
clc;
clear;

case_AGC_multi;

result = agc_gain_sensitivity(agc);

if ~result.hasUnstableEigenvalue
    fprintf('\nNo unstable eigenvalue found; use the largest-radius eigenvalue.\n');
else
    fprintf('\nRadial sensitivity averaged over unstable eigenvalues.\n');
end

for idx = 1:numel(result.labels)
    fprintf('%s: %.8g\n', result.labels{idx}, result.meanSensitivity(idx));
end
fprintf('\n');
