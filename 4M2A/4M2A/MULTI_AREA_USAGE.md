# 多区域 AGC 扩展说明

当前双区域入口仍然可用：

```matlab
case_Area2;
model_Area2;
solve_Area2;
```

如果要运行 3 个及以上区域，建议改用通用入口：

```matlab
main_AGC_multi
```

## 以后主要改哪里

只改 `case_AGC_multi.m` 里的 `agc.areas`。

每个区域对应 `agc.areas(i)`，需要填写：

- `name`：区域名称，例如 `'A'`、`'B'`、`'C'`
- `KP`、`KI`：该区域 PI 控制参数
- `beta`、`KS`、`KL`：该区域频率偏差系数、同步系数和联络线系数
- `R = [R_g1, R_g2]`
- `TG = [TG_g1, TG_g2]`
- `TT = [TT_g1, TT_g2]`
- `p = [p_g1, p_g2]`
- `M = [M_g1, M_g2]`
- `D = [D_g1, D_g2]`
- `sampleStart`：该区域采样时钟在一个周期内的起始偏移
- `samplePeriod`：采样周期；当前通用求解器要求所有区域相同

## 添加第 3 个区域的最小改法

在 `case_AGC_multi.m` 末尾追加：

```matlab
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
```

然后运行：

```matlab
main_AGC_multi
```

如果要算多区域 `KP/KI` 灵敏度，运行：

```matlab
sensitivity_KpKi_multi
```
