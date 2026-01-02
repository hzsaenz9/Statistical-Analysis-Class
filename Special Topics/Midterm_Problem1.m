clc;
close all;
clear all;

% Petal lengths for different flower colors
red_petal_lengths = [4.686864093, -1.585869908, 6.505989368, 0.964869191, 1.80760113, -4.711652799, 14.37320938, 3.944807054, 7.51236507, -2.597029755];
blue_petal_lengths = [9.211240702, 9.330614363, 10.62923856, 2.125175154, 2.937827407, 11.31235985, 11.27057513, 9.64795007, 10.39972277, 4.649083283];
green_petal_lengths = [3.5, 5.2, 4.8, 6.1, 4.9, 5.7, 4.2, 5.5, 3.9, 5.0]; % Example values for green petal lengths

% Calculate observed mean differences
mean_difference_red_blue = mean(blue_petal_lengths) - mean(red_petal_lengths);
mean_difference_red_green = mean(green_petal_lengths) - mean(red_petal_lengths);
mean_difference_blue_green = mean(green_petal_lengths) - mean(blue_petal_lengths);

% Number of permutations
num_permutations = 1000;

% Preallocate arrays for permuted mean differences
mean_permute_red_blue = zeros(1, num_permutations);
mean_permute_red_green = zeros(1, num_permutations);
mean_permute_blue_green = zeros(1, num_permutations);

for i = 1:num_permutations
    % Data randomization
    all_petal_lengths = [red_petal_lengths, blue_petal_lengths, green_petal_lengths]; % Combine petal lengths
    shuffled_lengths = all_petal_lengths(randperm(length(all_petal_lengths))); % Shuffle the combined lengths
    
    % Assign shuffled values back to red, blue, and green petal lengths
    red_petal_lengths_permuted = shuffled_lengths(1:length(red_petal_lengths));
    blue_petal_lengths_permuted = shuffled_lengths(length(red_petal_lengths)+1:length(red_petal_lengths)+length(blue_petal_lengths));
    green_petal_lengths_permuted = shuffled_lengths(length(red_petal_lengths)+length(blue_petal_lengths)+1:end);
    
    % Mean differences for permuted data
    mean_permute_red_blue(i) = mean(blue_petal_lengths_permuted) - mean(red_petal_lengths_permuted);
    mean_permute_red_green(i) = mean(green_petal_lengths_permuted) - mean(red_petal_lengths_permuted);
    mean_permute_blue_green(i) = mean(green_petal_lengths_permuted) - mean(blue_petal_lengths_permuted);
end

% Calculate p-values
p_permute_red_blue = mean(mean_permute_red_blue > mean_difference_red_blue); % One-tailed test
p_permute_red_green = mean(mean_permute_red_green > mean_difference_red_green); % One-tailed test
p_permute_blue_green = mean(mean_permute_blue_green > mean_difference_blue_green); % One-tailed test

% Display p-values
disp(['p-value (Red vs. Blue): ', num2str(p_permute_red_blue)]);
disp(['p-value (Red vs. Green): ', num2str(p_permute_red_green)]);
disp(['p-value (Blue vs. Green): ', num2str(p_permute_blue_green)]);

