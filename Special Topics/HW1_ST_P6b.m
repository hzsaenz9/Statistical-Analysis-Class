clc;
close all;
clear all;
% Fast Variables
Theta_1_3_Fast = [5.0000000e+000; 5.0000000e+000; 3.0000000e+000; 3.0000000e+000; 3.0000000e+000; 3.0000000e+000];
Theta_2_3_Fast = [-2.0000000e+000; -2.0000000e+000; 2.0000000e+000; 2.0000000e+000; 2.0000000e+000; 2.0000000e+000];
Theta_3_3_Fast = [3.0000000e+000; 3.0000000e+000; -3.0000000e+000; -3.0000000e+000; -3.0000000e+000; -3.0000000e+000];
u_3_Fast = [0.0000000e+000 -1.0000000e+000 2.0000000e+000 -1.0000000e+000 -4.0000000e+000 1.1000000e+001 -1.0000000e+001 -1.3000000e+001];
y_3_Fast = [1.2000000e+001; -1.2000000e+001; -2.0000000e+001; 2.8000000e+001; 4.0000000e+000; -9.2000000e+001];

% Slow Variables
Theta_1_Slow = [1.4048374e+001 1.3187308e+001 1.2408182e+001 1.1703200e+001 1.1065307e+001 1.0488116e+001 9.9658530e+000 9.4932896e+000 9.0656966e+000 8.6787944e+000 8.3287108e+000 8.0119421e+000 7.7253179e+000 7.4659696e+000 7.2313016e+000 7.0189652e+000 6.8268352e+000 6.6529889e+000 6.4956862e+000 6.3533528e+000 6.2245643e+000 6.1080316e+000 6.0025884e+000 5.9071795e+000 5.8208500e+000 5.7427358e+000 5.6720551e+000 5.6081006e+000 5.5502322e+000 5.4978707e+000 5.4504920e+000 5.4076220e+000];
Theta_2_Slow = [-1.4280961e+001 -1.2054801e+001 -1.0232175e+001 -8.7399345e+000 -7.5181916e+000 -6.5179132e+000 -5.6989545e+000 -5.0284478e+000 -4.4794833e+000 -4.0300292e+000 -3.6620474e+000 -3.3607693e+000 -3.1141037e+000 -2.9121509e+000 -2.7468060e+000 -2.6114331e+000 -2.5005990e+000 -2.4098558e+000 -2.3355616e+000 -2.2747346e+000 -2.2249337e+000 -2.1841601e+000 -2.1507775e+000 -2.1234462e+000 -2.1010692e+000 -2.0827485e+000 -2.0677487e+000 -2.0554680e+000 -2.0454133e+000 -2.0371813e+000 -2.0304415e+000 -2.0249234e+000];
Theta_3_Slow = [1.7737154e+001 1.5065761e+001 1.2878609e+001 1.1087921e+001 9.6218299e+000 8.4214958e+000 7.4387454e+000 6.6341373e+000 5.9753800e+000 5.4360351e+000 4.9944569e+000 4.6329232e+000 4.3369244e+000 4.0945811e+000 3.8961672e+000 3.7337197e+000 3.6007189e+000 3.4918270e+000 3.4026739e+000 3.3296815e+000 3.2699204e+000 3.2209921e+000 3.1809330e+000 3.1481354e+000 3.1212830e+000 3.0992982e+000 3.0812985e+000 3.0665615e+000 3.0544960e+000 3.0446175e+000 3.0365298e+000 3.0299080e+000];
u_Slow = [1.9915826e+000; -1.1926236e-001; -2.7272839e-001; 1.4444549e+000; -7.4413289e-002; -3.6251346e-001; -7.7703176e-001; -2.5011256e-001; -4.1868261e-001; 1.4148801e+000; -8.4739085e-001; 1.6613039e-001; -4.8190163e-002; -2.9772241e+000; 1.0069990e+000; 8.8436946e-001; -4.0586253e-001; -2.6191711e+000; -9.6858939e-001; 5.5532344e-001; 7.5945426e-001; -5.7204786e-001; 1.1580491e+000; -3.0800040e-001; 3.1708855e-003; -1.4060613e+000; 1.6240944e+000; 1.3962039e-001; -1.8166435e+000; -2.7891510e+000; 2.6241461e-001; 1.1922209e-001];
y_Slow = [3.3156704e+001; 2.0321216e+001; -1.8967676e+001; 1.2606483e+001; -6.4142339e+000; -6.6419608e-001; -8.7381722e+000; 1.4049385e+001; -1.6090132e+001; 1.2444094e+001; -5.4542250e+000; -2.2824369e+001; 1.6274997e+001; -8.9050674e+000; -1.3154993e+000; -1.3849309e+001; -9.1140647e-001; -3.4517652e+000; 4.3144787e-001; -3.6109670e+000; 1.0981422e+001; -6.1971975e+000; 4.3418090e+000; -8.9621308e+000; 1.2304936e+001; -7.1924102e+000; -5.5839904e+000; -1.1480069e+001; 1.2699905e+000; -8.5949645e+000];

% Fast RLS
alpha_Fast = 0.5;
m_Fast = 3;
P_t_minus_1_Fast = eye(m_Fast);
T_Fast = length(y_3_Fast);
figure;
disp('P_t Fast:')
for j = 1:m_Fast
    theta_hat_Fast = zeros(m_Fast, T_Fast);
    for i = 1:T_Fast
        if i >= m_Fast
            Phi_t_Fast = [u_3_Fast(i-2); u_3_Fast(i-1); u_3_Fast(i)];
            A_Fast = P_t_minus_1_Fast * Phi_t_Fast;
            B_Fast = alpha_Fast + (Phi_t_Fast' * P_t_minus_1_Fast * Phi_t_Fast);
            C_Fast = y_3_Fast(i) - (Phi_t_Fast' * theta_hat_Fast(:,i-1));
            theta_hat_Fast(:,i) = theta_hat_Fast(:,i-1) + (A_Fast / B_Fast) * C_Fast;
            D_Fast = (((P_t_minus_1_Fast * Phi_t_Fast) * Phi_t_Fast') * P_t_minus_1_Fast);
            E_Fast = alpha_Fast + (Phi_t_Fast' * P_t_minus_1_Fast * Phi_t_Fast);
            P_t_Fast = (1 / alpha_Fast) * (P_t_minus_1_Fast - (D_Fast / E_Fast));
            P_t_minus_1_Fast = P_t_Fast;
        end
    end
    subplot(m_Fast, 1, j);
    plot(1:T_Fast, theta_hat_Fast(j,:), 'LineWidth', 1.5, 'DisplayName', ['Theta ' num2str(j)]);
    xlabel('Time');
    ylabel(['Theta ' num2str(j)]);
    title(['Estimated Parameter Theta ' num2str(j) ' for Fast Variables']);
    legend('Location', 'best');
    disp(P_t_Fast);
end

disp('P_t Slow:')
% Slow RLS
alpha_Slow = 0.5;
P_t_minus_1_Slow = eye(m_Fast);
T_Slow = length(y_Slow);
figure;
for j = 1:m_Fast
    theta_hat_Slow = zeros(m_Fast, T_Slow);
    for i = 1:T_Slow
        if i >= m_Fast
            Phi_t_Slow = [u_Slow(i-2); u_Slow(i-1); u_Slow(i)];
            A_Slow = P_t_minus_1_Slow * Phi_t_Slow;
            B_Slow = alpha_Slow + (Phi_t_Slow' * P_t_minus_1_Slow * Phi_t_Slow);
            C_Slow = y_Slow(i) - (Phi_t_Slow' * theta_hat_Slow(:,i-1));
            theta_hat_Slow(:,i) = theta_hat_Slow(:,i-1) + (A_Slow / B_Slow) * C_Slow;
            D_Slow = (((P_t_minus_1_Slow * Phi_t_Slow) * Phi_t_Slow') * P_t_minus_1_Slow);
            E_Slow = alpha_Slow + (Phi_t_Slow' * P_t_minus_1_Slow * Phi_t_Slow);
            P_t_Slow = (1 / alpha_Slow) * (P_t_minus_1_Slow - (D_Slow / E_Slow));
            P_t_minus_1_Slow = P_t_Slow;
        end
    end
    subplot(m_Fast, 1, j);
    plot(1:T_Slow, theta_hat_Slow(j,:), 'LineWidth', 1.5, 'DisplayName', ['Theta ' num2str(j)]);
    xlabel('Time');
    ylabel(['Theta ' num2str(j)]);
    title(['Estimated Parameter Theta ' num2str(j) ' for Slow Variables']);
    legend('Location', 'best');
    disp(P_t_Slow);
end
