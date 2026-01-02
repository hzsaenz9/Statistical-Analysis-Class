clc;close all;clear all;
% Specify the full file path to your CSV file

file_path = 'C:/Users/hzsae/Desktop/Statistical Models/cytokine_data.csv';

% Read the data from the CSV file into a table, skipping the first row
data_matrix = csvread(file_path,1,1);
%data_matrix = csvread(file_path);

disp(data_matrix)

% Use zscore to standardize the data
standardized_data = zscore(data_matrix);

% Perform PCA on the standardized data
[coefficients, score, eigenvalues, ~, explained_variance] = pca(standardized_data);

% Plot the scores of the data on PC1 and PC2
figure;
scatter(score(:, 1), score(:, 2));
xlabel('PC1');
ylabel('PC2');
title('Scores Plot (PC1 vs PC2)');

% Plot the scores of the data on PC1 and PC2
figure;
scatter(score(:, 1), score(:, 2));
xlabel('PC1');
ylabel('PC2');
title('Scores Plot (PC1 vs PC2)');

% Draw 95% confidence ellipses using a Hotelling T^2 distribution
confidence_level = 0.95;
alpha = 1 - confidence_level;
num_samples = size(score, 1);
critical_value = sqrt((num_samples - 1) * finv(confidence_level, 2, num_samples - 2) / (num_samples - 2));

% Calculate covariance matrix
covariance_matrix = cov(score(:, 1), score(:, 2));

% Get eigenvalues and eigenvectors of covariance matrix
[eigenvectors, eigenvalues] = eig(covariance_matrix);

% Calculate angle of ellipse
theta = atan2(eigenvectors(2, 1), eigenvectors(1, 1));

% Calculate width and height of ellipse
width = 2 * critical_value * sqrt(eigenvalues(1, 1));
height = 2 * critical_value * sqrt(eigenvalues(2, 2));

% Calculate ellipse points
num_points = 100; % Number of points to approximate ellipse
t = linspace(0, 2 * pi, num_points);
x = width * cos(t);
y = height * sin(t);

% Rotate ellipse
x_rotated = x * cos(theta) - y * sin(theta);
y_rotated = x * sin(theta) + y * cos(theta);

% Translate ellipse to match mean of data
x_center = mean(score(:, 1));
y_center = mean(score(:, 2));
x_translated = x_rotated + x_center;
y_translated = y_rotated + y_center;

% Plot ellipse
hold on;
plot(x_translated, y_translated, 'r', 'LineWidth', 2);
hold off;

% Plot the percent variance captured by each of the first 5 principal components
figure;
bar(explained_variance(1:5));
xlabel('Principal Component');
ylabel('Percent Variance Explained');
title('Percent Variance Explained by Each Principal Component (First 5 PCs)');

% Create bar graphs of the loadings on PC1 and PC2
figure;
bar(coefficients(:, 1:2));
xlabel('Cytokine');
ylabel('Loading');
title('Loadings on PC1 and PC2');
legend('PC1', 'PC2');