function [T, J, B, info] = agc_build_model(params)
    % 构造 N 区域 AGC 描述系统和每个区域的采样矩阵。

    params = agc_normalize_params(params);
    numAreas = numel(params.areas);

    TBlocks = cell(1, numAreas);
    JBlocks = cell(1, numAreas);
    fBlocks = cell(1, numAreas);
    qBlocks = cell(1, numAreas);

    totalInertia = 0;
    totalDamping = 0;
    for idx = 1:numAreas
        [TBlocks{idx}, JBlocks{idx}, fBlocks{idx}, qBlocks{idx}] = ...
            agc_area_block(params.areas(idx));
        totalInertia = totalInertia + sum(params.areas(idx).M);
        totalDamping = totalDamping + sum(params.areas(idx).D);
    end

    T = blkdiag(TBlocks{:}, totalInertia);
    J = blkdiag(JBlocks{:}, -totalDamping);
    J(1:end - 1, end) = vertcat(fBlocks{:});
    J(end, 1:end - 1) = horzcat(qBlocks{:});

    n = size(T, 1);
    B = cell(1, numAreas);
    for idx = 1:numAreas
        areaOffset = (idx - 1) * 8;
        B{idx} = zeros(n, n);
        B{idx}(areaOffset + 3, areaOffset + 2) = params.areas(idx).p(1);
        B{idx}(areaOffset + 5, areaOffset + 2) = params.areas(idx).p(2);
    end

    info = struct( ...
        'params', params, ...
        'numAreas', numAreas, ...
        'areaStateCount', 8, ...
        'totalInertia', totalInertia, ...
        'totalDamping', totalDamping);
end
