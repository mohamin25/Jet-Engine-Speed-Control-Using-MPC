% Ts_mpc = 0.1;
% Np = 20; Nc = 5;
% 
% mpc03 = mpc(sys03_spd, Ts_mpc, Np, Nc);
% mpc05 = mpc(sys05_spd, Ts_mpc, Np, Nc);
% mpc07 = mpc(sys07_spd, Ts_mpc, Np, Nc);
% 
% for m = {mpc03,mpc05,mpc07}
%     m{1}.MV.Min = 0.2;  m{1}.MV.Max = 0.8;
%     m{1}.MV.RateMin = -0.05; m{1}.MV.RateMax = 0.05;
%     m{1}.Weights.OV = 1;
%     m{1}.Weights.MV = 0.1;
%     m{1}.Weights.MVRate = 0.2;
% end

Ts = 0.01;
Np = 20;
Nc = 2;


A = 1;
B = 0.1;
C = 1;
D = 0;

sys_init = ss(A, B, C, D, Ts);

ampcobj = mpc(sys_init, Ts, Np, Nc);

%min fuel
ampcobj.MV.Min = 0.3; 

%Max fuel
ampcobj.MV.Max = 0.8; 

%lowing rate
ampcobj.MV.RateMin = -0.08; 
%Nominal fuel
ampcobj.Model.Nominal.U = 0.3;
%Nominal RPM
ampcobj.Model.Nominal.Y = 16790;
%Rising rate
ampcobj.MV.RateMax = 0.08; 

ampcobj.Weights.OV = 2;

ampcobj.Weights.MV = 0.1;

ampcobj.Weights.MVRate = 1;

disp(ampcobj);



