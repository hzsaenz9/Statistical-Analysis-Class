% 1. Load and Preprocess Data
X = csvread('C:/Users/hzsae/Desktop/Statistical Models/Channels.csv');
data_stnd = zscore(X)
% Step 1: Perform ICA
[icasig, A, W] = fastICA(data_stnd', size(data_stnd, 2), 'kurtosis', 'off');
data_size = size(X, 1); % Assuming the number of rows represents the number of data points
start_time = 0; % Starting time
end_time = 2559; % Ending time
time = linspace(start_time, end_time, data_size); % Creating a linspace variable
figure;
scatter3(data_stnd(:,1), data_stnd(:,2), data_stnd(:,3)); % Assuming data has 3 channels
hold on;
for i = 1:size(A, 1)
quiver3(0, 0, 0, A(i,1), A(i,2), A(i,3), 'LineWidth', 2);
end
xlabel('Channel 1');
ylabel('Channel 2');
zlabel('Channel 3');
title('ICA: Data and IC Directions');
grid on;
legend('Data', 'IC1', 'IC2', 'IC3');
% Step 2: Overlay IC Directions
figure;
subplot(3, 1, 1);
plot(time, icasig(1, :))
title('IC1 Temporal Data')
xlabel('Time')
ylabel('Amplitude')
subplot(3, 1, 2);
plot(time, icasig(2, :))
title('IC2 Temporal Data')
xlabel('Time')
ylabel('Amplitude')
subplot(3, 1, 3);
plot(time, icasig(3, :))
title('IC3 Temporal Data')
xlabel('Time')
ylabel('Amplitude')
%Separation 
% Zero out scores associated with other sources
% Reconstruct sensor outputs associated with noise
score_noise = icasig;
score_noise([2,3], :) = 0;
reconstructed_noise = score_noise' * (inv(A))';
% Reconstruct sensor outputs associated with fetus
score_fetus = icasig;
score_fetus([1,3], :) = 0;
reconstructed_fetus = score_fetus' * (inv(A))';
% Reconstruct sensor outputs associated with mother
score_mother = icasig;
score_mother([1,2], :) = 0;
reconstructed_mother = score_mother' * (inv(A))';
% Plot reconstructed sensor outputs for each source
figure;
% Plot reconstructed sensor outputs associated with noise
subplot(3, 1, 1);
plot(reconstructed_noise(:,1));
xlabel('Time');
ylabel('Sensor Output');
title('Reconstructed Sensor Outputs for Noise');
% Plot reconstructed sensor outputs associated with fetus
subplot(3, 1, 2);
plot(reconstructed_fetus(:,2));
xlabel('Time');
ylabel('Sensor Output');
title('Reconstructed Sensor Outputs for Fetus');
% Plot reconstructed sensor outputs associated with mother
subplot(3, 1, 3);
plot(reconstructed_mother(:,3));
xlabel('Time');
ylabel('Sensor Output');
title('Reconstructed Sensor Outputs for Mother');

