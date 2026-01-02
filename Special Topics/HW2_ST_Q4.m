clc; 
clear all; 
close all;

xhat_0 = [0;0];
A = [1 1; 0 1];
H = [1 0];
Q = [1 0; 0 1];
P_0 = [10 0; 0 10];

%Time 
t = 50;
timestep = 1:50;

% Matrices for Kalman Filter
K = zeros(2, t);
P = zeros(2, 2, t);
Pt_1 = P_0;
Pt_tgt = zeros(2, 2, t);
yt = randn(1, t);

% Kalman Filter for Loop 
for i = 1:t
    xhat_1 = A * xhat_0;
    Pt_t = A * Pt_1 * A' + Q;
    K(:, i) = Pt_t * H' * inv(H * Pt_t * H' + (2 + (-1)^i));
    xhat_t = xhat_1 + K(:, i) * (yt(i) - H * xhat_1);
    Pt = (eye(2) - K(:, i) * H) * Pt_t;
    Pt_tgt(:, :, i) = A * Pt * A' + Q;
    P(:, :, i) = Pt;
    xhat_0 = xhat_t;
    Pt_1 = Pt;
end 

%Plot
figure;
plot(timestep, K);
title('Kalman Gain vs. Time')
xlabel('t (sec)')
ylabel('Kalman Gain')
legend('K_{11}', 'K_{22}')

%Plot
trace_P = zeros(1, 7);
trace_Pt_tgt = zeros(1, 7);
for i = 1:t 
    trace_P(i) = sum(diag(P(:, :, i)));
    trace_Pt_tgt(i) = sum(diag(Pt_tgt(:, :, i)));
end

figure; 
plot(timestep, trace_P, 'k', 'LineWidth', 1.5)
hold on;
title('Cov. Matrix vs. Time')
xlabel('t (sec)')
ylabel('Cov Matrix Values')
legend('Pt')
grid on

figure; 
plot(timestep, trace_Pt_tgt, 'r', 'LineWidth', 1.5)
hold on;
title('Cov. Matrix vs. Time')
xlabel('t (sec)')
ylabel('Cov Matrix Values')
legend('Pt_tgt')
grid on

