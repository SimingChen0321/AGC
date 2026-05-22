function [exp_At, integral_exp] = matrixExpAndIntegral(A, t)
    % 计算矩阵指数 exp(At) 和积分 int_0^t exp(Aτ) dτ
    %
    % 输入:
    %   A  - 方阵
    %   t  - 积分上限
    %
    % 输出:
    %   exp_At       - 矩阵指数 exp(At)
    %   integral_exp - 积分 int_0^t exp(Aτ) dτ
    
    n = size(A, 1);
    M = [A, zeros(n); eye(n), zeros(n)];
    exp_Mt = expm(M * t);

    exp_At = exp_Mt(1:n, 1:n);
    integral_exp = exp_Mt(n + 1:2 * n, 1:n);
end
