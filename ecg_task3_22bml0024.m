clc;
close all;
clear all;
x=load("D:\Matlab Codes\ecg_hfn.dat");
fs=1000;
N=length(x);
t=(1:N)/fs;
figure;
subplot(2,1,1);
plot(t,x);
title('High Frequency Noisy ECG Data');
xlabel('Time');
ylabel('Magnitude');

% Select the template
temp_start=683;
N_temp=720;
template=x(temp_start:temp_start+N_temp-1);
t1=(1:N_temp)/fs;
subplot(2,1,2);
plot(t1,template);
title('Template ECG');
xlabel('Time in sec');
ylabel('Magnitude');
%% Finding Cross Correlation
% No. of zeros padding
L=floor(N_temp/2)
x1=[zeros(L,1);x;zeros(L,1)]
for i=1:N
prod=template.*x1(i:i+N_temp-1);
% normalising
cross_corr(i)=sum(prod)/(norm(template)*norm(x1(i:i+N_temp-1)));
end
figure;
subplot(211);
plot(t,x); title('Noisy ECG'); xlabel('Time in sec'); ylabel('Magnitude');
subplot(212);
plot(t, cross_corr); title('Normalised cross-correlation'); xlabel('Time in sec'); ylabel('Cross-correlation');
%
% Apply threshold on cross corr and perform synchronised averaging for smoothing
threshold=0.8;
idx=find(cross_corr>threshold); % to get peak location
for i=1:length(idx)
if((idx(i)-L)>=1) && ((idx(i)+L)<=length(x))
sync_avg1(i,:)=x(idx(i)-L: idx(i)+L-1);
end
end
sync_avg = mean(sync_avg1);

% --- Figure 3: Display synchronized averaging waveform ---
figure(3);
subplot(2,1,1);
plot(t1, template, 'r');
title("Template ECG");
ylabel("Amplitude");
xlabel("Time (sec)");

subplot(2,1,2);
plot(t1, sync_avg, 'b');
title("Synchronized Averaging ECG Waveform");
ylabel("Amplitude");
xlabel("Time (sec)");
sgtitle("Sync Averaging at Threshold = 0.8");

% --- SNR Calculation and threshold variation ---
ref_signal = sync_avg;
E_ref = sum(ref_signal.^2);

threshold = 0.4:0.1:0.9;

figure(4); %  for multiple threshold comparison
for j = 1:length(threshold)
    idx = find(cross_corr > threshold(j));
    for i = 1:length(idx)
        if((idx(i)-L) >= 1) && ((idx(i)+L) <= length(x))
            sync_avg1(i,:) = x(idx(i)-L: idx(i)+L-1);
        end
    end
    sync_avg = mean(sync_avg1);
    noise = ref_signal - sync_avg;
    E_noise = sum(noise.^2);
    SNR = 10 * log10(E_ref / E_noise);
    
    subplot(2,3,j);
    plot(t1, sync_avg);
    title(['Th = ', num2str(threshold(j)), ', SNR = ', num2str(SNR, '%.2f'), ' dB']);
    xlabel('Time (sec)');
    ylabel('Amplitude');
end

sgtitle('Synchronized Averaging at Various Thresholds');
