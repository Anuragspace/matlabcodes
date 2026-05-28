%% ECG Peak Detection and Basic Cardiac Disorder Identification using Haar Wavelet Transform
% IMPORTANT: Ensure 'ecg_hfn.dat' is in the current MATLAB directory.
%% 1. Initialization and Data Loading
% Define Sampling Frequency (Fs) - CRITICAL: Use the actual Fs of your signal
Fs = 1000; % Assuming Fs = 1000 Hz (1 kHz) for high-frequency ECG
% Load the ECG data
try
    ecg_signal = load('ecg_hfn.dat');
catch
    error('Could not load ecg_hfn.dat. Make sure the file is in the current directory.');
end
L = length(ecg_signal);
time = (0:L-1)/Fs;
disp(['Signal loaded successfully. Length: ', num2str(L), ' samples.']);
%% 2. Discrete Wavelet Transform (DWT) - Haar Wavelet
% The Haar wavelet is 'db1' in MATLAB. Level 4 is chosen to isolate
% the QRS frequency band (approx. 62.5 Hz to 125 Hz for Fs=1000 Hz, often
% used to capture the QRS complex features after downsampling).
wname = 'db1';  % Haar wavelet
level = 4;      % Decomposition level
% Perform DWT
[C, L_dwt] = wavedec(ecg_signal, level, wname);
% Extract the Detail Coefficients at the selected level (D4)
D4 = detcoef(C, L_dwt, level);
disp('DWT (db1, level 4) performed successfully.');
%% 3. Peak Enhancement and Smoothing
% Squaring D4 enhances sharp peaks; Moving Average acts as an integrator.
% Squaring
D4_squared = D4.^2;
% Moving Average Filter (Integration)
% Window size is set to approximately 80 ms (standard for QRS integration)
window_s = 0.08;
window_size = round(Fs * window_s / (2^level)); % Adjust for DWT downsampling
kernel = ones(1, window_size) / window_size;
integrated_signal = conv(D4_squared, kernel, 'same');
disp('Signal squared and smoothed.');
%% 4. R-Peak Detection
% Using findpeaks to locate maxima in the processed signal.
% Define Peak Detection Parameters
min_peak_distance_s = 0.25; % Min R-R interval (e.g., 250ms for max 240 BPM)
min_peak_distance_samples = round(min_peak_distance_s * Fs / (2^level));
% MinPeakHeight is crucial - setting it as a fraction of the maximum value
min_peak_height = 0.5 * max(integrated_signal); % 50% of max value
% Find peaks in the integrated signal
[~, locs_dwt] = findpeaks(integrated_signal, ...
    'MinPeakDistance', min_peak_distance_samples, ...
    'MinPeakHeight', min_peak_height);
% Adjust peak locations back to the original signal index
R_peak_locations = locs_dwt * (2^level);
num_peaks = length(R_peak_locations);
disp(['Detected R-Peaks: ', num2str(num_peaks)]);
%% 5. Visualization of Detected R-Peaks
figure;
subplot(2,1,1);
plot(time, ecg_signal);
hold on;
% Plot detected R-peaks on the original signal
plot(time(R_peak_locations), ecg_signal(R_peak_locations), 'ro', 'MarkerSize', 8, 'LineWidth', 2);
title('ECG Signal with Detected R-Peaks (Haar Wavelet Method)');
xlabel('Time (s)');
ylabel('Amplitude (mV)');
legend('ECG Signal', 'R-Peaks');
hold off;
subplot(2,1,2);
plot(integrated_signal);
hold on;
plot(locs_dwt, integrated_signal(locs_dwt), 'r*');
title('Integrated and Smoothed Signal');
xlabel('DWT Sample Index');
ylabel('Integrated Amplitude');
hold off;
%% 6. Basic Cardiac Disorder Identification
% Analyze R-R intervals and Heart Rate (HR).
% Check if enough peaks were found for R-R calculation
if num_peaks < 2
    disp('Error: Not enough peaks detected for R-R interval analysis.');
else
    % Calculate R-R Intervals (in seconds)
    RR_intervals_samples = diff(R_peak_locations);
    RR_intervals_time = RR_intervals_samples / Fs;
    % Calculate Instantaneous Heart Rate (in Beats Per Minute - BPM)
    HR_BPM = 60 ./ RR_intervals_time;
    mean_HR = mean(HR_BPM);
    SDNN = std(RR_intervals_time) * 1000; % SDNN in milliseconds
    disp('------------------------------------------');
    disp('           Cardiac Analysis Results');
    disp('------------------------------------------');
    disp(['Mean Heart Rate (HR): ', num2str(mean_HR, '%.2f'), ' BPM']);
    disp(['Mean R-R Interval: ', num2str(mean(RR_intervals_time), '%.3f'), ' s']);
    disp(['R-R Variability (SDNN): ', num2str(SDNN, '%.2f'), ' ms']);
    disp(' ');
    % Basic Diagnosis Logic (Based on Adult Resting Rates)
    if mean_HR < 60
        disp('Diagnosis: **Bradycardia** (Slow Heart Rate)');
    elseif mean_HR > 100
        disp('Diagnosis: **Tachycardia** (Fast Heart Rate)');
    else
        disp('Diagnosis: **Normal Sinus Rhythm** (Based on Mean Rate)');
    end
    % Check for Arrhythmia (High Variability)
    % Note: SDNN threshold is highly contextual. 50 ms is a general marker.
    if SDNN > 50
         disp(['Observation: High R-R Variability observed (SDNN > 50ms),' ...
             ' potentially indicating **Arrhythmia** or high stress.']);
    else
         disp('Observation: R-R Variability is within normal range.');
    end
end