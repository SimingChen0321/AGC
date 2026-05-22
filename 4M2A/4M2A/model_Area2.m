%% 建立双区域 AGC 描述系统模型
params = area2_workspace_params();
[T, J, b1, b2] = area2_build_model(params);
n = size(T, 1);

clear params;
