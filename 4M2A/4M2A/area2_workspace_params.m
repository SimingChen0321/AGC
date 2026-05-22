function params = area2_workspace_params()
    % 从调用者工作区收集双区域 AGC 模型参数。
    %
    % 该函数用于保留原脚本式工作流：先运行 case_Area2.m，再按需覆盖参数，
    % 最后运行 model_Area2.m / solve_Area2.m 或灵敏度脚本。

    names = {
        'Tm', 'KLA', 'KLB', 'betaA', 'betaB', 'KSA', 'KSB', ...
        'KP_A', 'KP_B', 'KI_A', 'KI_B', ...
        'Sample_A', 'Sample_B', 'Start_A', 'Start_B', ...
        'p1', 'p2', 'p3', 'p4', ...
        'R1', 'R2', 'R3', 'R4', ...
        'TG1', 'TG2', 'TG3', 'TG4', ...
        'TT1', 'TT2', 'TT3', 'TT4', ...
        'M1', 'M2', 'M3', 'M4', ...
        'D1', 'D2', 'D3', 'D4'
    };

    params = struct();
    missing = {};
    for k = 1:numel(names)
        name = names{k};
        if evalin('caller', sprintf('exist(''%s'', ''var'')', name))
            params.(name) = evalin('caller', name);
        else
            missing{end + 1} = name; %#ok<AGROW>
        end
    end

    if ~isempty(missing)
        error('area2_workspace_params:MissingParameter', ...
            '缺少参数：%s。请先运行 case_Area2.m，或补齐这些变量。', ...
            strjoin(missing, ', '));
    end
end
