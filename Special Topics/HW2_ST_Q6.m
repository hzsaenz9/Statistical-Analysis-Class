clc; close all; clear all;

% Specify the file paths
file_y = 'C:/Users/hzsae/Downloads/y.txt';
data_y = importdata(file_y);
disp(data_y);

% Read the content of u.txt
file_u = 'C:/Users/hzsae/Downloads/u.txt';
data_u = importdata(file_u);
disp(data_u);

A_matrix = [0.8500 0.1500 0.0500; 0.0500 0.7000 0; 0.0500 -0.0500 0.7500];
B_vector = [10.0000; 0; 14.2103];
G_vector = [1; 1; 1];
H_matrix = [1 0 0];
R_scalar = 2.9862;
Q_scalar = 1.0129;

N_data = length(data_y);

% Initialize state estimate and covariance
x_estimate = zeros(3, 1); % Initial state estimate
P_covariance = eye(3); % Initial covariance matrix

% Kalman filter loop
for index = 1:N_data
    % Prediction
    x_estimate = A_matrix * x_estimate + B_vector * data_u(index);
    P_covariance = A_matrix * P_covariance * A_matrix' + G_vector * Q_scalar * G_vector';
    
    % Update
    K_gain = P_covariance * H_matrix' / (H_matrix * P_covariance * H_matrix' + R_scalar);
    x_estimate = x_estimate + K_gain * (data_y(index) - H_matrix * x_estimate);
    P_covariance = (eye(3) - K_gain * H_matrix) * P_covariance;
    
    % Store estimated states
    x1_estimate(index) = x_estimate(1);
    x2_estimate(index) = x_estimate(2);
    x3_estimate(index) = x_estimate(3);
end

% Plot estimated states over time
time_steps = 1:N_data;
figure;
subplot(3, 1, 1);
plot(time_steps, x1_estimate);
xlabel('Time');
ylabel('Te Estimates');
title('Estimated State Variables Over Time');
grid on;
subplot(3, 1, 2);
plot(time_steps, x2_estimate);
xlabel('Time');
ylabel('Tw Estimates');
grid on;
subplot(3, 1, 3);
plot(time_steps, x3_estimate);
xlabel('Time');
ylabel('L2 Estimates');
grid on;

% Display the final estimated state
disp('Final Estimated State: (Te, Tw, L2)');
disp(x_estimate);

disp('True State: (Te, Tw, L2)');
disp('2.5859');
disp('0.1912');
disp('0.2469');