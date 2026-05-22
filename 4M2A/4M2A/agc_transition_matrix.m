function [Phi, info] = agc_transition_matrix(params)
    % 计算 N 区域异步采样 AGC 系统的增广状态转移矩阵。
    %
    % 增广状态为 [x; x_sample_1; ...; x_sample_N]。其非零特征值用于
    % 判断异步采样系统在一个公共采样周期内的稳定性。

    params = agc_normalize_params(params);
    [T, J, B, modelInfo] = agc_build_model(params);
    [A, BReduced, reduction] = agc_reduce_descriptor(T, J, B);

    startTimes = [params.areas.sampleStart];
    [eventTimes, eventOrder] = sort(startTimes);
    BOrdered = BReduced(eventOrder);

    stateCount = size(A, 1);
    areaCount = numel(BOrdered);
    liftedCount = stateCount * (areaCount + 1);

    Phi = eye(liftedCount);
    lastTime = 0;
    for eventIdx = 1:areaCount
        dt = eventTimes(eventIdx) - lastTime;
        Phi = interval_matrix(A, BOrdered, dt) * Phi;
        Phi = reset_matrix(stateCount, areaCount, eventIdx) * Phi;
        lastTime = eventTimes(eventIdx);
    end

    dt = params.samplePeriod - lastTime;
    Phi = interval_matrix(A, BOrdered, dt) * Phi;

    zeroEvents = find(abs(eventTimes) <= 1e-12);
    for k = 1:numel(zeroEvents)
        Phi = reset_matrix(stateCount, areaCount, zeroEvents(k)) * Phi;
    end

    info = struct( ...
        'params', params, ...
        'model', modelInfo, ...
        'T', T, 'J', J, 'B', {B}, ...
        'AContinuous', A, 'BReduced', {BReduced}, ...
        'eventTimes', eventTimes, ...
        'eventOrder', eventOrder, ...
        'stateCount', stateCount, ...
        'areaCount', areaCount, ...
        'reduction', reduction);
end

function F = interval_matrix(A, B, dt)
    stateCount = size(A, 1);
    areaCount = numel(B);
    F = eye(stateCount * (areaCount + 1));

    [expA, intA] = matrixExpAndIntegral(A, dt);
    F(1:stateCount, 1:stateCount) = expA;

    for idx = 1:areaCount
        cols = stateCount * idx + (1:stateCount);
        F(1:stateCount, cols) = intA * B{idx};
    end
end

function R = reset_matrix(stateCount, areaCount, eventIdx)
    R = eye(stateCount * (areaCount + 1));
    rows = stateCount * eventIdx + (1:stateCount);

    R(rows, :) = 0;
    R(rows, 1:stateCount) = eye(stateCount);
end
