clc;
close all;
clear all;

X1 = [4.686864093, -1.585869908, 6.505989368, 0.964869191, 1.80760113, -4.711652799, 14.37320938, 3.944807054, 7.51236507, -2.597029755];
X2 = [9.211240702, 9.330614363, 10.62923856, 2.125175154, 2.937827407, 11.31235985, 11.27057513, 9.64795007, 10.39972277, 4.649083283];
uX1 = mean(X1);
uX2 = mean(X2);
uZ = uX2 - uX1;

sum1=0;
for i=1:length(X1)
    sum1=sum1+ (X1(i)-uX1)^2;
end
VX1=sum1/length(X1); %variance of X1
SDX1 = sqrt(VX1); %standard deviation of X1

sum2=0;
for i=1:length(X2)
    sum2=sum2+ (X2(i)-uX2)^2;
end
VX2=sum2/length(X2); %variance of X1
SDX2 = sqrt(VX2); %standard deviation of X2

VZ = VX1+VX2; %Variance of Z
SDZ = sqrt(VZ); %standard deviation of Z

SDuX1 = SDX1/sqrt(length(X1)); %Standard Deviation of muX1
VuX1 = (SDuX1)^2; %Variance of uX1

SDuX2 = SDX2/sqrt(length(X2)); %Standard Deviation of muX2
VuX2 = (SDuX2)^2; %Variance of uX2

VuZ = VuX1 +VuX2; %Variance of uZ
SDuZ = sqrt(VuZ) %Standard Deviation of uZ


y = cdf('Normal',0,uZ,SDuZ)

y2 = cdf('Normal',2*uZ,uZ,SDuZ)

Ptails = y+1-y2 %Probability of the mean not being at the tails


% Perform two-sample t-test
[h, p] = ttest(X1, X2);

% Display the results
fprintf('Two-sample t-test results:\n');
fprintf('   - Hypothesis: The means of the two groups are equal.\n');
fprintf('   - Null Hypothesis (H0): ');
if h == 0
    fprintf('Not rejected\n');
else
    fprintf('Rejected\n');
end

fprintf('   - p-value: %f\n', p);
fprintf('   - Significance level (alpha): 0.05\n');

% Check the significance based on the p-value
if p < 0.05
    fprintf('The difference between the groups is statistically significant (Reject H0).\n');
else
    fprintf('There is not enough evidence to reject the null hypothesis (Fail to reject H0).\n');
end





meanPermute = zeros(1, 1000); % Assuming 1000 permutations

for i = 1:1000
    % Data randomization
    randValues = [X1, X2]; % Combine X1 and X2 values
    randValues = randValues(randperm(length(randValues))); % Shuffle the combined values
    
    % Assign shuffled values back to X1 and X2
    X1_permuted = randValues(1:length(X1));
    X2_permuted = randValues(length(X1)+1:end);
    
    % Mean difference for permuted data
    meanPermute(i) = mean(X2_permuted) - mean(X1_permuted);
end

%P-value
%pPermute = mean(abs(meanPermute) > abs(uZ)) %Two-tailed test. 
pPermute = mean((meanPermute) > (uZ)) %Two-tailed would be removing the absolute values.

% Histogram
figure;
histogram(meanPermute, 'BinWidth', 0.1, 'Normalization', 'probability', 'EdgeColor', 'white');
hold on;
line([uZ, uZ], ylim, 'LineWidth', 2, 'Color', 'r');
title('Distribution of Mean Differences for Permuted Data');
xlabel('Mean Difference');
ylabel('Probability');
legend('Permuted Data', 'Observed Difference', 'Location', 'Best');
hold off;