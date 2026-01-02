% clc; close all; clear all;
% 
% % Load the X (cytokines) data
% X = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 1);
% Y = [2; 2; 2; 1; 1; 1; 6; 6; 6]; % Response variable Y
% 
% XZ = zscore(X);
% 
% % Perform Partial Least Squares Discriminant Analysis (PLS-DA)
% [XL, YL, XS, YS, beta, PCTVAR, stats] = plsregress(XZ, Y, 5); % Using 5 components
% 
% % Load the new CSV file
% new_data = csvread('C:/Users/hzsae/Desktop/Statistical Models/new_cytokine_data.csv', 1); % Adjust the path as needed
% % Concatenate or append the new information to your existing data matrix X
% 
% % Standardize the updated data matrix X
% mean_X = mean(X);
% std_dev_X = std(X);
% zx_new=zeros(3,32);
% for i = 1:32
%    zx_new(:,i)=(new_data(:,i)-mean_X(i))/std_dev_X(i);
% end
% new_Y=[ones(3,1) zx_new]*beta;
% X_new_Sd = (X_new - mean_X) ./ std_dev_X;
% 
% % Project the combined data onto the scores obtained from PLS model
% XS_new = X_new_Sd * XL; stats.w
% 
% % Plot the scores on latent variables (LVs) 1 and 2
% LV1_scores = XS_new(:, 1);
% LV2_scores = XS_new(:, 2);
% 
% % Plot both old and new data in the PLS with LV1 vs LV2
% figure;
% scatter(XS(:, 1), XS(:, 2), 'bo', 'filled'); % Plotting old data
% hold on;
% scatter(LV1_scores(end-size(new_data,1)+1:end), LV2_scores(end-size(new_data,1)+1:end), 'rx'); % Plotting new data
% hold off;
% xlabel('LV1 Scores');
% ylabel('LV2 Scores');
% title('Combined Data Scores Plot (LV1 vs LV2)');
% legend('Old Data', 'New Data');
% 
% %Multiply newnormalized X by beta and that way you get your new y values

clc; 
close all; 
clear all;

% Load the X (cytokines) data
data21 = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 1);
data21S1 = [2; 2; 2; 1; 1; 1; 6; 6; 6]; % Response variable Y

% Extract X and Y data
X = data21;
Y = data21S1;

Xstnd = zscore(X);
X_mean = mean(X);
X_std = std(X);

% Perform Partial Least Squares Regression
[XL, YL, XS, YS, BETA, PCTVAR] = plsregress(Xstnd, Y, 5); % 5 components

% Compute the percent variance of X captured by the first 5 components
percent_variance_X = cumsum(PCTVAR(1,:));

% Compute the percent variance of Y captured by the first 5 components
percent_variance_Y = cumsum(PCTVAR(2,:));

% Plot the scores on latent variables (LVs) 1 and 2 (2D plot)
figure;
scatter(XS(:,1), XS(:,2)); % Scatter plot of LV1 vs LV2
xlabel('LV1');
ylabel('LV2');
title('Scores Plot on Latent Variables (LV1 vs LV2)');

% Load the new X data
data21S2 = csvread('C:/Users/hzsae/Desktop/Statistical Models/new_cytokine_data.csv', 1);

% Extract and standardize the new X data using the same normalization as the original X data
X_new = data21S2;
X_new_stnd = (X_new - X_mean) ./ X_std;

% Predict Y values for the new X data using the PLS regression coefficients obtained from the original model
Y_predicted_new = [ones(size(X_new_stnd, 1), 1) X_new_stnd] * BETA;

% Perform Partial Least Squares Regression on the new X data
[XL_new, YS_new, XS_new, YS_new, BETA_new, PCTVAR_new] = plsregress(X_new_stnd, Y_predicted_new, 2); % 2 components

% Plot the projected scores of the new X data onto the existing scores plot
hold on;
scatter(XS_new(:,1), XS_new(:,2), 'Marker', 'x', 'DisplayName', 'New X Data');
legend('Original X Data', 'New X Data');
xlabel('LV1');
ylabel('LV2');
title('Scores Plot on Latent Variables (LV1 vs LV2)');
hold off;

% Display the predicted Y values for the new X data
disp('Predicted Y values for the new X data:');
disp(Y_predicted_new);
