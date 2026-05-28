% --- 1. Load the Audio Signals ---
try
    % Load the clean speech signal
    [clean_speech, fs] = audioread('sp30.wav');
    
    % Load the noisy speech signal
    noisy_speech = audioread('noisysignal.wav');
    
    % Ensure both signals have the same length (important for comparison)
    min_length = min(length(clean_speech), length(noisy_speech));
    clean_speech = clean_speech(1:min_length);
    noisy_speech = noisy_speech(1:min_length);
    
    disp(['Sample Rate (fs): ', num2str(fs), ' Hz']);
    disp(['Signal Length: ', num2str(min_length), ' samples']);
    
catch ME
    disp('Error loading audio files. Ensure ''sp30.wav'' and ''noisysignal.wav'' are in the current directory.');
    disp(['MATLAB Error: ', ME.message]);
    return;
end
% --- 2. Apply a Suitable Filter (Wiener Filter) ---
% A Wiener filter is often the best choice for general speech enhancement
% as it minimizes the mean squared error between the estimated signal and the clean signal.
% Estimate the noise power spectrum. 
% For this basic implementation, we assume the beginning of the noisy signal 
% (e.g., the first 100 ms) contains only noise. This is a common simplification.
noise_duration_samples = round(0.1 * fs); 
noise_segment = noisy_speech(1:noise_duration_samples);
% Calculate the Power Spectral Density (PSD) of the noise
noise_psd = abs(fft(noise_segment)).^2;
noise_psd = mean(noise_psd); % Simple average estimate
% A basic implementation of the Wiener filter in the frequency domain
NFFT = 2048; % Choose an appropriate FFT length
window = hamming(NFFT);
overlap = NFFT/2;
% Use MATLAB's built-in spectral subtraction/Wiener filter function for simplicity and robustness:
% 'enframe' segments the signal, 'stft' performs the FFT on segments
% A common, simple implementation is spectral subtraction, which is similar to a 
% frequency-domain Wiener filter under certain assumptions.
% For a *simpler*, often effective non-parametric Wiener filter:
filtered_speech = wiener2(noisy_speech, [5 1]); % Wiener filter with a 5x1 neighborhood for estimation
disp('Applied a basic 2D Wiener filter (wiener2).');
% --- Optional: Apply a simple Low-Pass Filter (LPF) for comparison ---
% This is useful if the noise is predominantly high-frequency (like 'hiss').
% [b, a] = butter(6, 4000/(fs/2), 'low'); % 6th order LPF with cutoff at 4000 Hz
% lpf_filtered_speech = filter(b, a, noisy_speech);
% --- 3. Compare the Filtered Signal with the Clean Signal ---
% Create a time vector for plotting
time_vector = (0:min_length-1) / fs;
figure; % Open a new figure window
% Subplot 1: Clean Signal
subplot(3, 1, 1);
plot(time_vector, clean_speech);
title('1. Original Clean Speech Signal (sp30.wav)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% Subplot 2: Noisy Signal
subplot(3, 1, 2);
plot(time_vector, noisy_speech);
title('2. Noisy Speech Signal (noisysignal.wav)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% Subplot 3: Filtered Signal vs. Clean Signal
subplot(3, 1, 3);
plot(time_vector, clean_speech, 'b', 'LineWidth', 1); % Plot clean signal in blue
hold on; 
plot(time_vector, filtered_speech, 'r--', 'LineWidth', 1); % Plot filtered signal in dashed red
hold off;
title('3. Filtered Noisy Signal vs. Clean Signal');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Clean Signal (Reference)', 'Wiener Filtered Signal');
grid on;
% --- 4. Optional: Play the Signals for Auditory Comparison ---
disp('Playing signals for auditory comparison (may take a moment)...');
sound(clean_speech, fs);
pause(min_length/fs + 0.5); % Wait for clean signal to finish
sound(noisy_speech, fs);
pause(min_length/fs + 0.5); % Wait for noisy signal to finish
sound(filtered_speech, fs);
disp('Finished playing signals.');
% --- 5. Optional: Calculate Signal-to-Noise Ratio (SNR) Improvement ---
% You would typically calculate SNR improvement, but it requires a precise
% definition of the noise-only segment and clean signal. A simpler measure
% is the Mean Squared Error (MSE) improvement.
mse_noisy = mean((clean_speech - noisy_speech).^2);
mse_filtered = mean((clean_speech - filtered_speech).^2);
disp('--------------------------------------------------');
disp(['Mean Squared Error (MSE) of Noisy Signal: ', num2str(mse_noisy)]);
disp(['Mean Squared Error (MSE) of Filtered Signal: ', num2str(mse_filtered)]);
if mse_filtered < mse_noisy
    disp('✅ **Filtering was successful**: MSE decreased, indicating a better match to the clean signal.');
else
    disp('❌ **Filtering was not successful**: MSE increased, indicating the filter may have distorted the signal.');
end
disp('--------------------------------------------------');