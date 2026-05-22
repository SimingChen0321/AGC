function result = agc_gain_sensitivity(params, relStep, absStep, unitCircleTol)
    % 计算所有区域 KP/KI 对关键特征值模的径向灵敏度。

    if nargin < 2, relStep = 1e-5; end
    if nargin < 3, absStep = 1e-7; end
    if nargin < 4, unitCircleTol = 1e-8; end

    params = agc_normalize_params(params);
    [Phi0, info] = agc_transition_matrix(params);
    [V, D] = eig(Phi0);
    lambda = diag(D);

    criticalIdx = find(abs(lambda) > 1 + unitCircleTol);
    hasUnstableEigenvalue = ~isempty(criticalIdx);
    if ~hasUnstableEigenvalue
        [~, criticalIdx] = max(abs(lambda));
    end

    [Wraw, Draw] = eig(Phi0.');
    leftLambda = diag(Draw);

    areaCount = numel(params.areas);
    labels = cell(1, 2 * areaCount);
    sens = zeros(numel(criticalIdx), 2 * areaCount);

    col = 0;
    for areaIdx = 1:areaCount
        for field = {'KP', 'KI'}
            col = col + 1;
            fieldName = field{1};
            labels{col} = sprintf('%s.%s', params.areas(areaIdx).name, fieldName);

            h = max(abs(params.areas(areaIdx).(fieldName)) * relStep, absStep);
            pPlus = params;
            pMinus = params;
            pPlus.areas(areaIdx).(fieldName) = params.areas(areaIdx).(fieldName) + h;
            pMinus.areas(areaIdx).(fieldName) = params.areas(areaIdx).(fieldName) - h;

            PhiPlus = agc_transition_matrix(pPlus);
            PhiMinus = agc_transition_matrix(pMinus);
            dPhi = (PhiPlus - PhiMinus) / (2 * h);

            for eigIdx = 1:numel(criticalIdx)
                idx = criticalIdx(eigIdx);
                lam = lambda(idx);
                v = V(:, idx);

                [~, leftIdx] = min(abs(leftLambda - lam));
                w = Wraw(:, leftIdx);

                dlam = (w.' * dPhi * v) / (w.' * v);
                sens(eigIdx, col) = real(conj(lam) / abs(lam) * dlam);
            end
        end
    end

    result = struct( ...
        'labels', {labels}, ...
        'sensitivity', sens, ...
        'meanSensitivity', mean(sens, 1), ...
        'lambda', lambda, ...
        'criticalIdx', criticalIdx, ...
        'hasUnstableEigenvalue', hasUnstableEigenvalue, ...
        'transitionInfo', info);
end
