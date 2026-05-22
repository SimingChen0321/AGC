function [T, J, f, q] = agc_area_block(area)
    % 构造单个区域的 8 阶描述系统块。

    Tm = area.Tm;
    KP = area.KP;
    KI = area.KI;
    beta = area.beta;
    KS = area.KS;
    KL = area.KL;
    R = area.R;
    TG = area.TG;
    TT = area.TT;

    T = [Tm  0      0      0      0      0      0      0;
         KP  1      0      0      0      0      0      0;
         0   0      TG(1)  0      0      0      0      0;
         0   0      0      TT(1)  0      0      0      0;
         0   0      0      0      TG(2)  0      0      0;
         0   0      0      0      0      TT(2)  0      0;
         0   0      0      0      0      0      0      0;
         0   0      0      0      0      0      0      0];

    J = [-1   0     0       0     0       0     1      0;
         -KI  0     0       0     0       0     0      0;
         0    0    -1       0     0       0     0      0;
         0    0     1      -1     0       0     0      0;
         0    0     0       0    -1       0     0      0;
         0    0     0       0     1      -1     0      0;
         0    0     0       beta  0       beta -1     -beta;
         0    0     0       0     0       0     0     -1];

    f = [0; 0; -1 / R(1); 0; -1 / R(2); 0; KS; KL];
    q = [0, 0, 0, 1, 0, 1, 0, -1];
end
