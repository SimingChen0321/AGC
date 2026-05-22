%% 多区域 AGC 参数模板
% 默认先复现当前双区域参数；扩展到 3 个及以上区域时，只需要修改 agc.areas。

case_Area2;
agc = agc_legacy_area2_params(area2_workspace_params());

% 示例：添加第 3 个区域时，复制下面几行并按你的系统参数修改。
areaC = agc.areas(1);
areaC.name = 'C';
areaC.KP = 0.29;
areaC.KI = 0.26;
areaC.beta = 1;
areaC.KS = 41;
areaC.KL = 0.5;
areaC.R = [0.05, 0.05];
areaC.TG = [0.1, 0.1];
areaC.TT = [0.3, 0.3];
areaC.p = [0.5, 0.5];
areaC.M = [10, 10];
areaC.D = [1, 1];
areaC.sampleStart = 2;
areaC.samplePeriod = agc.samplePeriod;
agc.areas(end + 1) = areaC;
