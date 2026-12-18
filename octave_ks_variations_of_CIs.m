%pkg load statistics

% random samples


% confidence intervals
load sampls_matlab
disp("Confidence intervals on 30 values with outlier")
z = 1.96;
C1 = mean(sampls) - (z * std(sampls)) / sqrt(length(sampls))
C2 = mean(sampls) + (z * std(sampls)) / sqrt(length(sampls))

e = 0.05;
N = 1.96 * std(sampls) / (e * mean(sampls))
N = N * N

disp("Confidence intervals on 30 values without outlier")
sampls=sampls(2:30);
z = 1.96;
C1 = mean(sampls) - (z * std(sampls)) / sqrt(length(sampls))
C2 = mean(sampls) + (z * std(sampls)) / sqrt(length(sampls))

e = 0.05;
N = 1.96 * std(sampls) / (e * mean(sampls))
N = N * N
clear all

% t
disp("Confidence intervals on 10 values without outlier")
load sampls_matlab
t = 2.228;
xshort = sampls(1:11);
clear sampls
sampls = xshort
C1 = mean(sampls) - (t * std(sampls)) / sqrt(length(sampls))
C2 = mean(sampls) + (t * std(sampls)) / sqrt(length(sampls))