clc; close all; clear all;

% Load the X (cytokines) data
X = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 1);
Y = [2; 2; 2; 1; 1; 1; 6; 6; 6]; % Response variable Y

XZ = zscore(X);

% Perform Partial Least Squares Discriminant Analysis (PLS-DA)
[XL, YL, XS, YS, beta, PCTVAR] = plsregress(XZ, Y, 5); % Using 5 components

% Compute the percent variance of X captured by the first 5 components
percent_variance_X = cumsum(PCTVAR(1, :)) * 100;

% Compute the percent variance of Y captured by the first 5 components
percent_variance_Y = cumsum(PCTVAR(2, :)) * 100;

% Load the new CSV file
new_data = csvread('C:/Users/hzsae/Desktop/Statistical Models/new_cytokine_data.csv', 1); % Adjust the path as needed

% Concatenate or append the new information to your existing data matrix X
X_new = [X; new_data];
% Standardize the updated data matrix X
mean_X = mean(X);
std_dev_X = std(X);
%X Standardized
X_new_Sd = (new_data-mean_X)./std_dev_X;
% Project the new data onto the scores obtained from PLS model
XS_new = X_new_Sd * XL;

% Plot the new scores on latent variables (LVs) 1 and 2
LV1_scores_new = XS_new(:, 1);
LV2_scores_new = XS_new(:, 2);
figure;
scatter(LV1_scores_new, LV2_scores_new);
xlabel('LV1 Scores');
ylabel('LV2 Scores');
title('New Data Scores Plot (LV1 vs LV2)');

% % Predict the Y values for the new data points
% Y_predicted = [ones(size(XS_new, 1), 1) XS_new] .* beta;
% 
% % Display the predicted Y values
% disp('Predicted Y values for the new data:');
% disp(Y_predicted);

% Predict the Y values for the new data points
Y_predicted = [ones(size(XS_new, 1), 1) XS_new] * beta;

% Display the predicted Y values
disp('Predicted Y values for the new data:');
disp(Y_predicted);