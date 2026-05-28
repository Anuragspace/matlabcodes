% Task C: Speech Signal Filtering (Denoising with Wiener Filter)
clc;
close all;
clear all;
% --- 1. Acquire Speech Signals ---
% Note: The SNR calculation below requires the 'clean_speech' to determine 
% the exact amount of noise added.
[audioclean, Fs] = audioread("D:\Matlab Codes\sp30.wav");
[noisysignal, ~] = audioread("D:\Matlab Codes\noisysignal.wav");
% Ensure both signals have the same length
min_len = min(length(audioclean), length(noisysignal));
clean_speech = audioclean(1:min_len);
noisy_speech = noisysignal(1:min_len);
% IMPORTANT: Wiener filter requires signals to be in column format (Nx1)
if size(clean_speech, 2) > size(clean_speech, 1)
    clean_speech = clean_speech.';
end
if size(noisy_speech, 2) > size(noisy_speech, 1)
    noisy_speech = noisy_speech.';
end
N = length(clean_speech);
t = (0:N-1) / Fs;
% --- Initial SNR Calculation ---
initial_noise = noisy_speech - clean_speech;
snr_initial = snr(clean_speech, initial_noise);
fprintf('Initial Signal-to-Noise Ratio (SNR): %.2f dB\n', snr_initial);
% --- 2. Apply Suitable Filter (Adaptive Wiener Filter) ---
% Step A: Estimate Noise Variance
% We assume the first 0.2 seconds contains primarily noise for estimation.
noise_segment = noisy_speech(1:round(0.2 * Fs));
% Calculate the estimated *scalar* noise variance (power)
estimated_noise_variance = var(noise_segment);
% Step B: Apply Wiener Filter
% The Wiener filter works on local blocks defined by the neighborhood size.
% Size for 1D processing: [window_size, 1]
frame_length = round(0.03 * Fs); % 30 ms window size
% Apply the Wiener filter directly to the noisy signal, using the calculated 
% noise variance as the third argument. This is the correct way to use wiener2 
% for 1D signals.
filtered_speech_wiener = wiener2(noisy_speech, [frame_length, 1], estimated_noise_variance);
% --- 3. Compare the Filtered Signal with the Signal Acquired without Noise ---
% Calculate Final SNR
final_noise_wiener = filtered_speech_wiener - clean_speech;
snr_final_wiener = snr(clean_speech, final_noise_wiener);
fprintf('Final SNR (Wiener Filter Output): %.2f dB\n', snr_final_wiener);
fprintf('SNR Improvement After Wiener Filtering: %.2f dB\n', snr_final_wiener - snr_initial);
% --- Plotting: Time Domain Comparison ---
figure('Name', 'Time Domain Comparison: Speech Denoising (Wiener Filter)');
subplot(3, 1, 1);
plot(t, clean_speech, 'k');
title('A. Original Clean Speech Signal (Without Noise)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
subplot(3, 1, 2);
plot(t, noisy_speech, 'r');
title('B. Noisy Speech Signal (Acquired With Noise)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
subplot(3, 1, 3);
plot(t, filtered_speech_wiener, 'b');
title('C. Filtered Speech Signal (Denoised with Wiener Filter)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% --- Plotting: Frequency Domain Comparison (PSD) ---
figure('Name', 'Frequency Domain Comparison (PSD)');
% Use Pwelch for Power Spectral Density estimation
window_size = 512;
noverlap = 256;
nfft = 1024;
[Pxx_clean, F_clean] = pwelch(clean_speech, window_size, noverlap, nfft, Fs);
[Pxx_noisy, ~] = pwelch(noisy_speech, window_size, noverlap, nfft, Fs);
[Pxx_filtered, ~] = pwelch(filtered_speech_wiener, window_size, noverlap, nfft, Fs);
plot(F_clean, 10*log10(Pxx_clean), 'k', 'LineWidth', 2);
hold on;
plot(F_clean, 10*log10(Pxx_noisy), 'r', 'LineWidth', 1);
plot(F_clean, 10*log10(Pxx_filtered), 'b', 'LineWidth', 2);
title('Power Spectral Density (PSD) Comparison');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');
legend('Clean Speech PSD', 'Noisy Speech PSD', 'Filtered Speech PSD (Wiener)', 'Location', 'best');
xlim([0 Fs/2]);
grid on;
