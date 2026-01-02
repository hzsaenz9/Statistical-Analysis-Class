clc;
close all;
clear all;

phi = [0;1] 
phit = phi'
y = 1
theta = [1;1]
P = [2/3,-2/3;-2/3,2/3]

X = theta+((P*phi)/(1+phi'*phi*phi))

X = [3 1 4 2; 2 1 -6 1]
b = [6; 1; -3; 4]
P = inv(X * X');
B = (X * b);

theta_hat = P*B;

disp('Least Squares Estimate:');
disp(theta_hat);

% Augmented matrices
X_augmented = [3 1 4 2 2; 2 1 -6 1 2]
b_augmented = [6; 1; -3; 4; 3]
P_augmented = inv(X_augmented * X_augmented');
B_augmented = (X_augmented * b_augmented);

theta_hat_revised_batch = P_augmented * B_augmented;

disp('Revised Estimate by Batch Processing:');
disp(theta_hat_revised_batch);

%Recursive 
theta_hat_recursive = theta_hat; 
for i = 5
   K = (P * X_augmented(:, i)) / ((X_augmented(:, i)' * P * X_augmented(:, i)) + 1);
   P = P - ((P * X_augmented(:, i)) * (X_augmented(:, i)' * P) / ((X_augmented(:, i)' * P * X_augmented(:, i)) + 1));
   theta_hat_recursive = theta_hat_recursive + K * (b_augmented(i) - X_augmented(:, i)' * theta_hat_recursive);
end


disp('Revised Estimate by Recursive Algorithm:');
disp(theta_hat_recursive);