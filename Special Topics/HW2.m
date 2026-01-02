clc; close all; clear all;

% Load the X (cytokines) and Y (response variable) data
X = csvread('C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv', 1, 1);
Y = [2; 2; 2; 1; 1; 1; 6; 6; 6]; % Response variable Y

XZ = zscore(X);

% Perform Partial Least Squares Discriminant Analysis (PLS-DA)
[XL, YL, XS, YS, beta, PCTVAR] = plsregress(XZ, Y, 5); % Using 5 components

% Compute the percent variance of X captured by the first 5 components
percent_variance_X = cumsum(PCTVAR(1, :)) * 100;

% Compute the percent variance of Y captured by the first 5 components
percent_variance_Y = cumsum(PCTVAR(2, :)) * 100;

% Plot the scores on latent variables (LVs) 1 and 2
LV1_scores = XS(:, 1);
LV2_scores = XS(:, 2);
figure;
scatter(LV1_scores, LV2_scores);
xlabel('LV1 Scores');
ylabel('LV2 Scores');
title('Scores Plot (LV1 vs LV2)');



