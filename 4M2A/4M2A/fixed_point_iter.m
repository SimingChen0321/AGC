function [N1, N2, conv_flag, iter_num] = fixed_point_iter(A, B, C, D, n, epsilon, max_iter, delta)
    % 不动点迭代法求解矩阵方程组:
    %   N1 = A + B * inv(N2)
    %   N2 = C * inv(N1) + D
    %
    % 输入参数:
    %   A, B, C, D   - 已知系数矩阵 (n×n)
    %   n            - 矩阵维度
    %   epsilon      - 收敛阈值 (默认: 1e-6)
    %   max_iter     - 最大迭代次数 (默认: 1000)
    %   delta        - 防止矩阵奇异的小扰动 (默认: 1e-8)
    %
    % 输出参数:
    %   N1, N2       - 求解得到的矩阵
    %   conv_flag    - 收敛标志 (true: 收敛, false: 未收敛)
    %   iter_num     - 实际迭代步数

    if nargin < 5
        error('至少需要输入 A, B, C, D 和 n');
    end
    if nargin < 6, epsilon = 1e-6; end
    if nargin < 7, max_iter = 1000; end
    if nargin < 8, delta = 1e-8; end

    N1_prev = eye(n) + delta;
    N2_prev = eye(n) + delta;

    conv_flag = false;
    iter_num = 0;

    while iter_num < max_iter
        iter_num = iter_num + 1;

        try
            N2_inv = pinv(N2_prev);
        catch
            error('不动点迭代失败：N2 在第 %d 步奇异', iter_num);
        end
        N1_curr = A + B * N2_inv;

        try
            N1_inv = pinv(N1_curr);
        catch
            error('不动点迭代失败：N1 在第 %d 步奇异', iter_num);
        end
        N2_curr = C * N1_inv + D;

        err_N1 = norm(N1_curr - N1_prev, 'fro');
        err_N2 = norm(N2_curr - N2_prev, 'fro');

        if err_N1 + err_N2 < epsilon
            conv_flag = true;
            N1 = N1_curr;
            N2 = N2_curr;
            return;
        end

        N1_prev = N1_curr;
        N2_prev = N2_curr;
    end

    N1 = N1_prev;
    N2 = N2_prev;
end
