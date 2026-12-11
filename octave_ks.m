
%random samples
clear all
disp("Trying match...")
normal_samples=normrnd(5,3,10000,1);
disp("Accept if p>a...")

[pval, ks] = kolmogorov_smirnov_test(normal_samples,'norm',5,3)

%data_samples

disp("Trying with data...")
clear all
load sampls_matlab
disp("Accept if p>a...")
[pval, ks] = kolmogorov_smirnov_test(sampls,'norm',mean(sampls),std(sampls))


%try rejection
normal_samples=normrnd(5,3,1000,1);
disp("Trying rejection...")
disp("Accept if p>a...")
[pval, ks] = kolmogorov_smirnov_test(normal_samples,'norm',150000,15000)

%confidence intervals

load sampls_matlab
z=1.96;
C1=mean(sampls)-(z*std(sampls))/sqrt(length(sampls))
C2=mean(sampls)+(z*std(sampls))/sqrt(length(sampls))

e = 0.05;
N=1.96*std(sampls)/(e*mean(sampls))
N=N*N
clear all

%t
load sampls_matlab
t=2.228;
xshort=sampls(1:11);
clear sampls
sampls=xshort
C1=mean(sampls)-(t*std(sampls))/sqrt(length(sampls))
C2=mean(sampls)+(t*std(sampls))/sqrt(length(sampls))



