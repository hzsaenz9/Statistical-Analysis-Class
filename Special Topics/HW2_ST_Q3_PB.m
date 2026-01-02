clc;
clear variables;
close all;

% Define parameters
Q_vals = [1, 10, 100, 200];
R_vals = [1, 10, 100, 200];
P_initial = 100;
num_steps = 100;

% Initialize plots
figure;

for idx = 1:length(Q_vals)
    Q_val = Q_vals(idx);
    R_val = R_vals(idx);
    
    % Initialize variables
    estimated_state = zeros(1, num_steps);
    predicted_state = zeros(1, num_steps);
    error_covariance = zeros(1, num_steps);
    predicted_covariance = zeros(1, num_steps);
    kalman_gain = zeros(1, num_steps);
    
    % Initial conditions
    estimated_state(1) = 0;
    predicted_state(1) = 0;
    error_covariance(1) = P_initial;
    
    % Kalman filter loop
    for t = 2:num_steps
        % Prediction step
        predicted_state(t) = estimated_state(t-1);
        predicted_covariance(t) = error_covariance(t-1) + Q_val;
        
        % Update Kalman gain
        kalman_gain(t) = predicted_covariance(t) / (R_val + predicted_covariance(t));
        
        % Generate measurement
        measurement = predicted_state(t) + R_val;
        
        % Update state estimate
        estimated_state(t) = predicted_state(t) + kalman_gain(t) * (measurement - predicted_state(t));
        
        % Update error covariance
        error_covariance(t) = (1 - kalman_gain(t)) * predicted_covariance(t);
    end
    
    % Plot results
    subplot(length(Q_vals), 3, 3*(idx-1)+1);
    plot(1:num_steps, error_covariance, 'r', 1:num_steps, predicted_covariance, 'b');
    xlabel('Time');
    ylabel('Value');
    title(['Q = ', num2str(Q_val), ', R = ', num2str(R_val)]);
    legend('A posteriori error covariance', 'A priori error covariance');
    
    subplot(length(Q_vals), 3, 3*(idx-1)+2);
    plot(1:num_steps, predicted_state, 'c', 1:num_steps, estimated_state, 'm');
    xlabel('Time');
    ylabel('Value');
    title(['Q = ', num2str(Q_val), ', R = ', num2str(R_val)]);
    legend('A priori state', 'A posteriori state');
    
    subplot(length(Q_vals), 3, 3*idx);
    plot(1:num_steps, kalman_gain, 'g');
    xlabel('Time');
    ylabel('Value');
    title(['Q = ', num2str(Q_val), ', R = ', num2str(R_val)]);
    legend('Kalman gain');
end
