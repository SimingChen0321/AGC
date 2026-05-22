function [A, B1, B2, reduction] = area2_reduce_descriptor(T, J, b1, b2)
    % 双区域旧接口：内部使用通用 N 区域降阶函数。

    [A, BReduced, reduction] = agc_reduce_descriptor(T, J, {b1, b2});
    B1 = BReduced{1};
    B2 = BReduced{2};
end
