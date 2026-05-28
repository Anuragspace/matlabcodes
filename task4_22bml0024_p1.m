clear all;
close all;
eegf3=load("D:\Matlab Codes\eeg2-f3.dat");
fs=100;
N=length(eegf3);
t=(1:N)/fs;
eegc3=load("D:\Matlab Codes\eeg2-c3.dat");
t1= (1:length(eegc3))/fs;

figure;
subplot(211);
plot(t,eegf3);
title("EEG-F3"); xlabel("Time in seconds"); ylabel("Amplitude");
subplot(212);
plot(t,eegc3);
title("EEG-C3"); xlabel("Time in seconds"); ylabel("Amplitude");

% Plotting the template from C3
tmp= eegc3(130:230);
l_temp= length(tmp);
figure; 
plot((130:230)/ fs, tmp);
title("Template"); xlabel("Time in seconds"); ylabel("Amplitude");

% Cross-Correlation between F3 and the template
x1= [zeros(1,50), eegf3',zeros(1,50)]; %column vector

%Normalizing cross-correlation
for j=1:length(eegf3)
 prod= tmp'.*x1(j:j+l_temp-1);
 cross_corr(j)= sum(prod)/(norm(x1(j:j+l_temp-1))*norm(tmp));
end

figure;
subplot(3,1,1); plot(t,eegc3);
title("EEG-C3"); xlabel("Time in seconds"); ylabel("Amplitude");
subplot(3,1,2);plot(t,cross_corr);
title("cross-corr"); xlabel("Time in seconds"); ylabel("Amplitude");

% cross correlation thresholding
th=0.5*max(cross_corr);
bin_corr=cross_corr>th;
corr_th=bin_corr.*cross_corr;

subplot(3,1,3);
plot(1:length(corr_th),corr_th);
title('threshold cross correlation of EEG-F3 with template')

% histogram of delay between peaks
% peak detection
n=1;
for j=2:length(corr_th)-1
 if corr_th(j)>corr_th(j-1) && corr_th(j)<corr_th(j+1)
 peak_loc(n)=j;
 n=n+1;
 end
end

% delay between the peaks
peak_loc_delay=diff(peak_loc);
[counts,~]=hist(peak_loc_delay,1:50);
figure;
stem(counts);
title("Histogram of delay between peaks for EEG-F3");

% finding the index of max count of histogram
[~,ind]=max(counts);

% calculating dominant frequency
freq=1/(ind/fs);
disp(['Corresponding frequency for EEG_F3 is ' num2str(freq)])