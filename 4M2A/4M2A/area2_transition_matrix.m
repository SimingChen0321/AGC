function [Phi, info] = area2_transition_matrix(params)
    % 计算一个采样周期内的双区域状态转移矩阵。

    [T, J, b1, b2] = area2_build_model(params);
    [A, B1, B2, reduction] = area2_reduce_descriptor(T, J, b1, b2);

    [expA1, intA1] = matrixExpAndIntegral(A, params.Start_B);
    [expA2, intA2] = matrixExpAndIntegral(A, params.Sample_B - params.Start_B);

    F11 = expA1 + intA1 * B1;
    F12 = intA1 * B2;
    F21 = intA2 * B1;
    F22 = expA2 + intA2 * B2;

    [N1, N2, convFlag, iterNum] = fixed_point_iter(F11, F12, F21, F22, size(A, 1));
    Phi = N2 * N1;

    info = struct( ...
        'T', T, 'J', J, 'b1', b1, 'b2', b2, ...
        'AContinuous', A, 'B1', B1, 'B2', B2, ...
        'F11', F11, 'F12', F12, 'F21', F21, 'F22', F22, ...
        'N1', N1, 'N2', N2, ...
        'conv_flag', convFlag, 'iter_num', iterNum, ...
        'reduction', reduction);
end
