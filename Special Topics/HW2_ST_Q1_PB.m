clc; 
close all; 
clear all;

% Load the X (cytokines) data
data21 = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 1);
data21S1 = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 0); % Response variable Y

% Extract X and Y data
X = data21;
Y = data21S1(:, 1); % Assuming Y is the first column in the file

% Perform Partial Least Squares Discriminant Analysis (PLS-DA)
[XL, YL, XS, YS, BETA, PCTVAR] = plsregress(X, Y, 5); % 5 components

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
X_new_stnd = zscore(X_new);

% Project the new X data onto the existing PLS model
XS_new = X_new_stnd * XL;

% Plot the projected scores of the new X data onto the existing scores plot
hold on;
scatter(XS_new(:,1), XS_new(:,2), 'Marker', 'x', 'DisplayName', 'New X Data');
legend('Original X Data', 'New X Data');
xlabel('LV1');
ylabel('LV2');
title('Scores Plot on Latent Variables (LV1 vs LV2)');
hold off;

% Display the projected scores of the new X data
disp('Projected scores of the new X data:');
disp(XS_new);
