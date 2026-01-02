clc;close all;clear all
% Load data from the text file
data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\AorticFlowInput.txt');

% Determine the number of rows needed
numRows = ceil(numel(data) / 10);

% Reshape the data into a matrix with 10 columns
reshapedData = NaN(numRows, 10);

% Initialize the index for accessing data
idx = 1;

% Fill the reshapedData matrix
for i = 1:numRows
    if i == 1
        % Fill the first row normally
        reshapedData(i, :) = data(idx : idx + 9);
    else
        % Fill subsequent rows starting from the last value of the previous row
        reshapedData(i, 1) = reshapedData(i-1, end);
        reshapedData(i, 2:end) = data(idx : idx + 8);
    end
    % Update the index for the next row
    idx = idx + 9;
end
phi = reshapedData;

output_data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\BloodPressureOutput.txt');

% Determine the number of columns needed for the reshaped output data
numCols_output = ceil(numel(output_data) / 10);

% Reshape the output data into a matrix with 10 rows
reshapedOutput = NaN(10, numCols_output);

% Initialize the index for accessing data
idx_output = 1;

% Fill the reshapedOutput matrix
for i = 1:numCols_output
    reshapedOutput(:, i) = output_data(idx_output : idx_output + 9);
    % Update the index for the next column
    idx_output = idx_output + 10;
end
y = reshapedOutput;
P = inv(phi * phi');
B = (phi * y);

theta_hat10 = P*B;

clc;close all;

data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\AorticFlowInput.txt');
% Determine the number of rows needed for the reshaped input data
numRows_phi = ceil(numel(data) / 100);

% Reshape the input data into a matrix with 100 columns
reshapedData = NaN(numRows_phi, 100);

% Initialize the index for accessing data
idx = 1;

% Fill the reshapedData matrix
for i = 1:numRows_phi
    if i == 1
        % Fill the first row normally
        reshapedData(i, :) = data(idx : idx + 99);
    else
        % Fill subsequent rows starting from the last value of the previous row
        reshapedData(i, 1) = reshapedData(i-1, end);
        reshapedData(i, 2:end) = data(idx : idx + 98);
    end
    % Update the index for the next row
    idx = idx + 99;
end
phi = reshapedData;

output_data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\BloodPressureOutput.txt');
% Determine the number of columns needed for the reshaped output data
numCols_output = ceil(numel(output_data) / 100);

% Reshape the output data into a matrix with 100 rows
reshapedOutput = NaN(100, numCols_output);

% Initialize the index for accessing data
idx_output = 1;

% Fill the reshapedOutput matrix
for i = 1:numCols_output
    if idx_output + 99 <= numel(output_data)
        reshapedOutput(:, i) = output_data(idx_output : idx_output + 99);
    else
        reshapedOutput(1:numel(output_data)-idx_output+1, i) = output_data(idx_output:end);
    end
    % Update the index for the next column
    idx_output = idx_output + 100;
end
y = reshapedOutput;

P = inv(phi * phi');
B = (phi * y);

theta_hat100 = P*B;

clc;close all;

data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\AorticFlowInput.txt');
% Determine the number of rows needed for the reshaped input data
numRows_phi = ceil(numel(data) / 1000);

% Reshape the input data into a matrix with 1000 columns
reshapedData = NaN(numRows_phi, 1000);

% Initialize the index for accessing data
idx = 1;

% Fill the reshapedData matrix
for i = 1:numRows_phi
    if i == 1
        % Fill the first row normally
        reshapedData(i, :) = data(idx : idx + 999);
    else
        % Fill subsequent rows starting from the last value of the previous row
        if idx + 999 <= numel(data)
            reshapedData(i, :) = data(idx : idx + 999);
        else
            reshapedData(i, 1:numel(data)-idx+1) = data(idx:end);
        end
    end
    % Update the index for the next row
    idx = idx + 1000;
end
phi = reshapedData;

output_data = load('C:\Users\hzsae\Downloads\data3-2\data3-2\BloodPressureOutput.txt');
% Determine the number of columns needed for the reshaped output data
numCols_output = ceil(numel(output_data) / 1000);

% Reshape the output data into a matrix with 100 rows
reshapedOutput = NaN(1000, numCols_output);

% Initialize the index for accessing data
idx_output = 1;

% Fill the reshapedOutput matrix
for i = 1:numCols_output
    if idx_output + 999 <= numel(output_data)
        reshapedOutput(:, i) = output_data(idx_output : idx_output + 999);
    else
        reshapedOutput(1:numel(output_data)-idx_output+1, i) = output_data(idx_output:end);
    end
    % Update the index for the next column
    idx_output = idx_output + 1000;
end
y = reshapedOutput;

P = inv(phi * phi');
B = (phi * y);

theta_hat1000 = P*B;