clc;
close all;
clear;

% Define theodolite station coordinates
x1 = 0; y1 = 0;
x2 = 1; y2 = 0;
x3 = 0.5; y3 = sqrt(3)/2;

% Define initial estimate for ship's location
x0 = 0.5; y0 = 0.5;

% Define observed angular measurements
alpha1 = deg2rad(60); % angle in radians
alpha2 = deg2rad(45);
alpha3 = deg2rad(30);

% Function to calculate residuals
residuals = @(x) [tan(alpha1) - (x(2) - y1)/(x(1) - x1);
                  tan(alpha2) - (x(2) - y2)/(x(1) - x2);
                  tan(alpha3) - (x(2) - y3)/(x(1) - x3)];

% Initial guess
x_guess = [x0; y0];

% Apply least squares
options = optimoptions('lsqnonlin', 'Display', 'off');
result = lsqnonlin(residuals, x_guess, [], [], options);

% Check for NaN or Inf values in the result
if any(isnan(result)) || any(isinf(result))
    disp('Error: Unable to converge or invalid result.');
else
    x_estimate = result(1);
    y_estimate = result(2);

    disp(['Optimal estimate for ship''s location: (', num2str(x_estimate), ', ', num2str(y_estimate), ')']);
end
