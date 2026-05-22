function [A, BReduced, reduction] = agc_reduce_descriptor(T, J, B)
    % 消去代数变量，得到连续状态矩阵和各区域采样矩阵。

    n = size(T, 1);
    dynamicIdx = find(any(T ~= 0, 2));
    algebraicIdx = setdiff(1:n, dynamicIdx);

    T11 = T(dynamicIdx, dynamicIdx);
    T12 = T(dynamicIdx, algebraicIdx);
    J11 = J(dynamicIdx, dynamicIdx);
    J12 = J(dynamicIdx, algebraicIdx);
    J21 = J(algebraicIdx, dynamicIdx);
    J22 = J(algebraicIdx, algebraicIdx);

    J22J21 = J22 \ J21;
    Tbar = T11 - T12 * J22J21;

    A = Tbar \ (J11 - J12 * J22J21);

    BReduced = cell(size(B));
    for idx = 1:numel(B)
        BReduced{idx} = Tbar \ ( ...
            B{idx}(dynamicIdx, dynamicIdx) ...
            - B{idx}(dynamicIdx, algebraicIdx) * J22J21);
    end

    reduction = struct( ...
        'dynamicIdx', dynamicIdx, ...
        'algebraicIdx', algebraicIdx, ...
        'Tbar', Tbar, ...
        'J22J21', J22J21);
end
