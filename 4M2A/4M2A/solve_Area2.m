% 输入：T, J, b1, b2, Sample_B, Start_B
%% 消去代数变量并处理采样矩阵
[A_continuous, B1, B2, reduction] = area2_reduce_descriptor(T, J, b1, b2);
ti = reduction.dynamicIdx;
tj = reduction.algebraicIdx;

%% 不动点迭代计算状态转移矩阵
[expA1, intA1] = matrixExpAndIntegral(A_continuous, Start_B);
[expA2, intA2] = matrixExpAndIntegral(A_continuous, Sample_B - Start_B);

A = expA1 + intA1 * B1;
B = intA1 * B2;
C = intA2 * B1;
D = expA2 + intA2 * B2;

[N1, N2, conv_flag, iter_num] = fixed_point_iter(A, B, C, D, size(A, 1));
Phi = N2 * N1;

%% 计算特征值
eig_sim = eig(Phi);
