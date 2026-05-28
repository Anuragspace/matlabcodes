%% PCG Signal Segmentation and AR Model PSD Estimation (Final Corrected Code)

% --- 1. Define Parameters ---
filename = 'pcg.xlsx'; % Or 'pcg.xlsx - Sheet1.csv' if you rename the file
Fs = 1000; % Sampling frequency in Hz (KEEP)
P = 8;    % AR Model Order (INCREASED for better resolution)
cycle_length_sec = 1.0; % Assumed cardiac cycle length (60 BPM)
% --- 2. Load and Clean Data ---
try
% Use readmatrix for robust reading (assumes signal in first column)
    pcg_signal = readmatrix(filename);
    pcg_signal = pcg_signal(:, 1);
catch ME
    error(['Error loading file: ', ME.message, ' Check filename and data format.']);
end
% Data Cleaning: Ensure all values are finite before processing
finite_indices = isfinite(pcg_signal);
if any(~finite_indices)
    disp('Warning: Non-finite values found. Interpolating...');
    valid_indices = find(finite_indices);
    nan_inf_indices = find(~finite_indices);
    if isempty(valid_indices)
         error('The signal contains no valid data points.');
    end
    % Interpolate missing points
    pcg_signal(nan_inf_indices) = interp1(valid_indices, pcg_signal(valid_indices), nan_inf_indices, 'linear', 'extrap');
end

% Normalize (mean removal and amplitude scaling)
pcg_signal = pcg_signal - mean(pcg_signal);
pcg_signal = pcg_signal / max(abs(pcg_signal));

% --- 3. Band-Pass Filtering (Essential for cleaning noise) ---
disp('Applying band-pass filter (25 Hz - 400 Hz)...');
f_low = 25;   % Lower cut-off frequency

f_high = 400; % Upper cut-off frequency (max Fs/2 is 500 Hz)

Wn = [f_low, f_high] / (Fs/2); % Normalized cut-off frequencies

 

[b, a] = butter(4, Wn, 'bandpass');

pcg_signal_filtered = filtfilt(b, a, pcg_signal); % Zero-phase filtering
% --- 4. Segmentation (Simplified) ---

cycle_length_samples = round(Fs * cycle_length_sec);
if length(pcg_signal_filtered) < cycle_length_samples

    error('Signal is too short for the assumed cycle length.');

end
pcg_cycle = pcg_signal_filtered(1 : cycle_length_samples);
% Systolic segment: S1 to S2 (~40% of cycle)

systolic_end = round(0.40 * cycle_length_samples);

systolic_segment = pcg_cycle(1 : systolic_end);
% Diastolic segment: S2 to next S1 (~60% of cycle)

diastolic_segment = pcg_cycle(systolic_end + 1 : cycle_length_samples);
fprintf('\nSegmentation complete. Systolic: %d samples, Diastolic: %d samples.\n', length(systolic_segment), length(diastolic_segment));
% --- 5. Apply AR Modeling (Burg Method) and Derive PSD ---
% 5.1 PSD for Systolic Segment
[Ps_db, Ws] = pburg(systolic_segment, P, [], Fs);
Fs_systole_Hz = Ws; % pburg returns frequency vector in Hz when Fs is provided
% 5.2 PSD for Diastolic Segment
[Pd_db, Wd] = pburg(diastolic_segment, P, [], Fs);
Fs_diastole_Hz = Wd;
disp('AR Model PSD calculation complete.');
% --- 6. Visualization of Results ---

figure('Name', 'AR Model PSD for PCG Segments (Corrected)');
subplot(2,1,1);
plot(Fs_systole_Hz, 10*log10(Ps_db));
title(['AR Model PSD for Systolic Segment (Order=', num2str(P), ', Fs=', num2str(Fs), ' Hz)']);
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');
grid on;
xlim([0, Fs/2]);
subplot(2,1,2);
plot(Fs_diastole_Hz, 10*log10(Pd_db));
title(['AR Model PSD for Diastolic Segment (Order=', num2str(P), ', Fs=', num2str(Fs), ' Hz)']);
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');

grid on;

xlim([0, Fs/2]);

 

%% 7. Plot PCG Cycle and Segments (Time-Domain Visualization)

 

figure('Name', 'PCG Cycle and Segmented Parts');

t_cycle = (0 : cycle_length_samples - 1) / Fs; % Time vector for the cycle

 

% Plot the entire cardiac cycle

plot(t_cycle, pcg_cycle, 'k-', 'LineWidth', 1);
hold on;

grid on;
% Highlight the Systolic Segment (S1 to S2, typically including a murmur)

t_systolic = (0 : length(systolic_segment) - 1) / Fs;

plot(t_systolic, systolic_segment, 'r', 'LineWidth', 2.5);

% Highlight the Diastolic Segment (S2 to next S1)
t_diastolic_start = length(systolic_segment) / Fs;
t_diastolic = t_diastolic_start + (0 : length(diastolic_segment) - 1) / Fs;
plot(t_diastolic, diastolic_segment, 'b', 'LineWidth', 2.5);
title('PCG Signal Segmentation (Example Single Cycle)');
xlabel('Time (seconds)');
ylabel('Amplitude (Normalized)');
legend({'Full Cycle', 'Systolic Segment (S1-S2)', 'Diastolic Segment (S2-S1)'}, 'Location', 'best');
hold off;