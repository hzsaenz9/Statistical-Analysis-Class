clc;
close all;
clear all;

X1 = [1,2,3,4,5,6,7,8,9,10];
X2 = [3,3.777777778,4.555555556,5.333333333,6.111111111,6.888888889,7.666666667,8.444444444,9.222222222,10];
Y1 = [23.42511597,24.28688417,32.38818112,19.63268597,-15.01661642,64.2221229,-18.85897609,28.65845732,61.5837182,54.89608408];
Y2 = [-10.20958653,4.360702628,47.80055492,11.51419135,57.2903849,28.04945496,33.77724685,107.9707198,72.91921281,70.10885404];

uX1 = mean(X1);
uX2 = mean(X2);
uY1 = mean(Y1);
uY2 = mean(Y2);

sumx1y1=0;
for i=1:length(X1)
    sumx1y1=sumx1y1+ (X1(i)-uX1)*(Y1(i)-uY1);
end
sumxy_1 = sumx1y1

sumx1_2=0;
for i=1:length(X1)
    sumx1_2=sumx1_2+ (X1(i)-uX1)^2;
end
sumx_12 = sumx1_2

B1 = sumxy_1/sumx_12 %Beta1_1
B01 = uY1-B1*uX1 %Beta01



sumx2y2=0;
for i=1:length(X2)
    sumx2y2=sumx2y2+ (X2(i)-uX2)*(Y2(i)-uY2);
end
sumxy_2 = sumx2y2

sumx2_2=0;
for i=1:length(X2)
    sumx2_2=sumx2_2+ (X2(i)-uX2)^2;
end
sumx_22 = sumx2_2;

B2 = sumxy_2/sumx_22 %Beta1_2
B02 = uY2-B2*uX2 %Beta0_2

sumy1=0;
for i=1:length(Y1)
    sumy1=sumy1+ (Y1(i)-uY1)^2;
end
VY1=sumy1/length(Y1); %variance of Y1
SDY1 = sqrt(VY1) %standard deviation of Y1

VB1 = (SDY1)^2/sumx_12; %Variance of B1
uB1 = B1;
SDB1 = sqrt(VB1) %Standard Deviation of B1
y1_1 = cdf('Normal',0,uB1,SDB1);
y1_2 = cdf('Normal',2*uB1,uB1,SDB1);
p1 = y1_1 +1-y1_2


sumy2=0;
for i=1:length(Y2)
    sumy2=sumy2+ (Y2(i)-uY2)^2;
end
VY2=sumy2/length(Y2); %variance of Y1
SDY2 = sqrt(VY2) %standard deviation of Y2

VB2 = (SDY2)^2/sumx_22 %Variance of B1
SDB2 = sqrt(VB2) %Standard Deviation of B1
uB2 = B2;
y2_1 = cdf('Normal',0,uB2,SDB2);
y2_2 = cdf('Normal',2*uB2,uB2,SDB2);
p2 = y2_1 +1-y2_2
Vuy2 = (SDY2)/length(Y2); %Variance of muy2
VB02 = Vuy2 + uX2^2 * VB2 %Variance of b02
SDB02 = sqrt(VB02); %Standard deviation of B02
uB02 = B02;
y02_1 = cdf('Normal',0,uB02,SDB02);
y02_2 = cdf('Normal',2*uB02,uB02,SDB02);
p02 = y02_1 +1-y02_2

y_pred1 = B1 * X1 + B01;
y_pred2 = B2 * X2 + B02;

% Plot the data points
scatter(X1, Y1, 'filled');
hold on;
scatter(X2, Y2, 'filled');

% Plot the regression lines
plot(X1, y_pred1, 'r', 'LineWidth', 2);
plot(X2, y_pred2, 'g', 'LineWidth', 2);

% Add labels and title
xlabel('X');
ylabel('Y');
title('Linear Regression Plot');

% Add legend
legend('Data 1', 'Data 2', 'Linear Regression 1', 'Linear Regression 2', 'Location', 'northwest');

% Show grid
grid on;

% Hold off to end plotting
hold off;