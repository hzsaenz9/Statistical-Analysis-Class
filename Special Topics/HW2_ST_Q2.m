clc; clear; close all;

X = csvread('C:/Users/hzsae/Desktop/Statistical Models/Channels.csv');

t = (0:size(X, 1)-1) / 256;  % Assuming 256 Hz sampling rate

% Plot each channel separately
figure;
subplot(3, 1, 1);
plot(t, X(:, 1));
title('Channel 1');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3, 1, 2);
plot(t, X(:, 2));
title('Channel 2');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3, 1, 3);
plot(t, X(:, 3));
title('Channel 3');
xlabel('Time (s)');
ylabel('Amplitude');

X_std = zscore(X);

% Perform PCA
[coeff, ~, ~, ~, explained] = pca(X_std);
% 
% % Plot the explained variance ratio
% figure;
% bar(explained);
% xlabel('Principal Component');
% ylabel('Explained Variance (%)');
% title('Explained Variance Ratio');
% 
% % Visualize the principal components
% figure;
% for i = 1:size(coeff, 2)
%     subplot(3, 1, i);
%     plot((1:size(coeff, 1)) / 256, coeff(:, i));  % Adjusted time scale
%     title(['Principal Component ', num2str(i)]);
%     xlabel('Time (s)');
%     ylabel('Coefficient');
% end

% Plot the percent variance captured for each channel
figure;
bar(explained);
xlabel('Principal Component');
ylabel('Explained Variance (%)');
title('Explained Variance Ratio');

% Overlay the direction in space associated with each PC onto a 3D plot of the data in each channel
figure;
for i = 1:size(coeff, 2)
    subplot(3, 1, i);
    plot3(X(:,1), X(:,2), X(:,3), '.'); % Plot original data in 3D
    hold on;
    % Plot the direction of the PC as a vector
    quiver3(0, 0, 0, coeff(1,i), coeff(2,i), coeff(3,i), 'r', 'LineWidth', 2);
    title(['PC ', num2str(i), ' Direction']);
    xlabel('Channel 1');
    ylabel('Channel 2');
    zlabel('Channel 3');
    grid on;
    hold off;
end

% Plot the temporal data associated with each source identified via PCA
source_data = X_std * coeff(:,1:3);

% Plot each source separately in subplots
figure;

subplot(3, 1, 1);
plot(t, source_data(:, 1));
xlabel('Time (s)');
ylabel('Amplitude');
title('Temporal Data of Source 1');

subplot(3, 1, 2);
plot(t, source_data(:, 2));
xlabel('Time (s)');
ylabel('Amplitude');
title('Temporal Data of Source 2');

subplot(3, 1, 3);
plot(t, source_data(:, 3));
xlabel('Time (s)');
ylabel('Amplitude');
title('Temporal Data of Source 3');


% Perform PCA
[coeff, score, ~, ~, explained] = pca(X_std);

% Reconstruct sensor outputs associated with each source
fetus_output = score(:, 1) * coeff(:, 1)';
mother_output = score(:, 2) * coeff(:, 2)';
noise_output = score(:, 3) * coeff(:, 3)';

% Plot the reconstructed sensor outputs associated with each source
figure;
subplot(3, 1, 1);
plot(t, fetus_output);
xlabel('Time (s)');
ylabel('Amplitude');
title('Reconstructed Sensor Output for Fetus');

subplot(3, 1, 2);
plot(t, mother_output);
xlabel('Time (s)');
ylabel('Amplitude');
title('Reconstructed Sensor Output for Mother');

subplot(3, 1, 3);
plot(t, noise_output);
xlabel('Time (s)');
ylabel('Amplitude');
title('Reconstructed Sensor Output for Noise');