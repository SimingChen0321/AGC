function params = agc_normalize_params(params)
    % 检查并补齐通用多区域 AGC 参数结构。

    if ~isfield(params, 'areas')
        params = agc_legacy_area2_params(params);
    end

    numAreas = numel(params.areas);
    if numAreas < 1
        error('agc_normalize_params:NoArea', '至少需要配置 1 个区域。');
    end

    requiredFields = {'Tm', 'KP', 'KI', 'beta', 'KS', 'KL', ...
        'R', 'TG', 'TT', 'p', 'M', 'D', 'sampleStart'};

    for idx = 1:numAreas
        for k = 1:numel(requiredFields)
            name = requiredFields{k};
            if ~isfield(params.areas(idx), name) || isempty(params.areas(idx).(name))
                error('agc_normalize_params:MissingAreaField', ...
                    '第 %d 个区域缺少字段 %s。', idx, name);
            end
        end

        if ~isfield(params.areas(idx), 'name') || isempty(params.areas(idx).name)
            params.areas(idx).name = sprintf('Area%d', idx);
        end

        if ~isfield(params.areas(idx), 'samplePeriod') || isempty(params.areas(idx).samplePeriod)
            if isfield(params, 'samplePeriod') && ~isempty(params.samplePeriod)
                params.areas(idx).samplePeriod = params.samplePeriod;
            else
                error('agc_normalize_params:MissingSamplePeriod', ...
                    '第 %d 个区域缺少 samplePeriod，且顶层也没有 samplePeriod。', idx);
            end
        end

        validate_pair(params.areas(idx).R, idx, 'R');
        validate_pair(params.areas(idx).TG, idx, 'TG');
        validate_pair(params.areas(idx).TT, idx, 'TT');
        validate_pair(params.areas(idx).p, idx, 'p');
        validate_pair(params.areas(idx).M, idx, 'M');
        validate_pair(params.areas(idx).D, idx, 'D');
    end

    periods = [params.areas.samplePeriod];
    if max(abs(periods - periods(1))) > 1e-10
        error('agc_normalize_params:DifferentSamplePeriods', ...
            '当前通用求解器要求所有区域使用相同 samplePeriod。');
    end
    params.samplePeriod = periods(1);

    starts = [params.areas.sampleStart];
    if any(starts < -1e-12) || any(starts >= params.samplePeriod + 1e-12)
        error('agc_normalize_params:InvalidSampleStart', ...
            'sampleStart 必须位于 [0, samplePeriod) 区间内。');
    end
end

function validate_pair(value, areaIndex, fieldName)
    if numel(value) ~= 2
        error('agc_normalize_params:InvalidPairField', ...
            '第 %d 个区域的 %s 必须是长度为 2 的向量。', areaIndex, fieldName);
    end
end
