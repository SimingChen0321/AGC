function [T, J, b1, b2] = area2_build_model(p)
    % 双区域旧接口：内部使用通用 N 区域建模函数。

    agcParams = agc_legacy_area2_params(p);
    [T, J, B] = agc_build_model(agcParams);
    b1 = B{1};
    b2 = B{2};
end
