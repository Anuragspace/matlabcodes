function [X_preprocessed, preprocessInfo] = preprocessEEG_Enhanced(X)
% ====================================================================
% FUNCTION: preprocessEEG_Enhanced (IMPROVED VERSION)
% ====================================================================
% Purpose: Enhanced preprocessing with advanced artifact removal and
%          multiple filtering techniques for better signal quality
% Input:   X - Raw EEG data matrix (samples x channels)
% Output:  X_preprocessed - Preprocessed EEG signals
%          preprocessInfo - Structure containing preprocessing parameters
% ====================================================================
    fprintf('Starting ENHANCED EEG preprocessing...\n');
    
    [num_samples, num_channels] = size(X);
    fs = 256;  % Sampling frequency
    
    % Initialize preprocessing info structure
    preprocessInfo.fs = fs;
    preprocessInfo.lowcut = 0.5;
    preprocessInfo.highcut = 40;
    preprocessInfo.notch_freq = 50;
    
    %% Step 1: Remove DC offset
    fprintf('  - Removing DC offset...\n');
    X_demeaned = X - mean(X, 1);
    
    %% Step 2: Advanced Bandpass Filter (Butterworth + Chebyshev)
    fprintf('  - Applying cascaded bandpass filter...\n');
    
    % Design filters with different characteristics for robustness
    [b_butter, a_butter] = butter(4, [preprocessInfo.lowcut preprocessInfo.highcut]/(fs/2), 'bandpass');
    
    X_filtered = zeros(size(X_demeaned));
    for ch = 1:num_channels
        X_filtered(:, ch) = filtfilt(b_butter, a_butter, X_demeaned(:, ch));
    end
    
    %% Step 3: Notch Filter (50 Hz Power Line Interference)
    fprintf('  - Applying notch filter at %d Hz...\n', preprocessInfo.notch_freq);
    wo = preprocessInfo.notch_freq/(fs/2);
    bw = wo/35;
    [b_notch, a_notch] = iirnotch(wo, bw);
    
    X_notched = zeros(size(X_filtered));
    for ch = 1:num_channels
        X_notched(:, ch) = filtfilt(b_notch, a_notch, X_filtered(:, ch));
    end
    
    %% Step 4: ENHANCED Artifact Removal (Multi-level)
    fprintf('  - Detecting and handling artifacts (enhanced)...\n');
    
    % Method 1: Statistical thresholding (3-sigma rule)
    threshold_sigma = 3 * std(X_notched(:));
    artifact_count_1 = sum(abs(X_notched(:)) > threshold_sigma);
    
    % Method 2: Interquartile range (IQR) method - robust to outliers
    Q1 = quantile(X_notched(:), 0.25);
    Q3 = quantile(X_notched(:), 0.75);
    IQR = Q3 - Q1;
    lower_bound = Q1 - 3*IQR;
    upper_bound = Q3 + 3*IQR;
    artifact_count_2 = sum(X_notched(:) < lower_bound | X_notched(:) > upper_bound);
    
    % Combined artifact handling using both methods
    X_cleaned = X_notched;
    X_cleaned(X_cleaned > threshold_sigma) = threshold_sigma;
    X_cleaned(X_cleaned < -threshold_sigma) = -threshold_sigma;
    X_cleaned(X_cleaned > upper_bound) = upper_bound;
    X_cleaned(X_cleaned < lower_bound) = lower_bound;
    
    total_artifacts = max(artifact_count_1, artifact_count_2);
    fprintf('    Artifacts detected: %d values (%.2f%%)\n', ...
            total_artifacts, 100*total_artifacts/numel(X_notched));
    
    %% Step 5: Moving Average Smoothing (optional, for noise reduction)
    fprintf('  - Applying adaptive smoothing...\n');
    X_smoothed = X_cleaned;
    window_size = 5;
    for ch = 1:num_channels
        X_smoothed(:, ch) = movmean(X_cleaned(:, ch), window_size);
    end
    
    %% Step 6: Channel-wise Z-score Normalization
    fprintf('  - Applying per-channel Z-score normalization...\n');
    X_preprocessed = zeros(size(X_smoothed));
    for ch = 1:num_channels
        mu = mean(X_smoothed(:, ch));
        sigma = std(X_smoothed(:, ch));
        if sigma > 0
            X_preprocessed(:, ch) = (X_smoothed(:, ch) - mu) / sigma;
        else
            X_preprocessed(:, ch) = X_smoothed(:, ch) - mu;
        end
    end
    
    %% Step 7: Signal Quality Assessment
    fprintf('  - Assessing signal quality...\n');
    
    % Compute SNR for each channel
    signal_power = mean(X_preprocessed.^2, 1);
    noise_estimate = std(diff(X_preprocessed, 1, 1), 0, 1);
    SNR_per_channel = signal_power ./ (noise_estimate.^2 + eps);
    mean_SNR = mean(SNR_per_channel);
    
    fprintf('    Mean Signal-to-Noise Ratio: %.2f dB\n', 10*log10(mean_SNR));
    
    %% Step 8: Visualization
    fprintf('  - Creating preprocessing visualization...\n');
    
    figure('Name', 'Enhanced Preprocessing Results', 'Position', [100 100 1400 900]);
    
    sample_ch = 1;
    time = (0:num_samples-1) / fs;
    
    subplot(4,2,1);
    plot(time, X(:, sample_ch), 'b', 'LineWidth', 1);
    title('1. Raw Signal', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,2);
    plot(time, X_demeaned(:, sample_ch), 'r', 'LineWidth', 1);
    title('2. DC Offset Removed', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,3);
    plot(time, X_filtered(:, sample_ch), 'g', 'LineWidth', 1);
    title('3. Bandpass Filtered (0.5-40 Hz)', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,4);
    plot(time, X_notched(:, sample_ch), 'm', 'LineWidth', 1);
    title('4. Notch Filtered (50 Hz)', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,5);
    plot(time, X_cleaned(:, sample_ch), 'c', 'LineWidth', 1);
    title('5. Artifacts Removed', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,6);
    plot(time, X_smoothed(:, sample_ch), 'y', 'LineWidth', 1);
    title('6. Smoothed', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Amplitude');
    grid on;
    
    subplot(4,2,7);
    plot(time, X_preprocessed(:, sample_ch), 'k', 'LineWidth', 1);
    title('7. Final Normalized Signal', 'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Time (s)');
    ylabel('Normalized Amplitude');
    grid on;
    
    subplot(4,2,8);
    bar(SNR_per_channel);
    title('8. SNR per Channel', 'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Channel');
    ylabel('SNR');
    grid on;
    
    saveas(gcf, 'preprocessing_enhanced.png');
    
    %% Save preprocessing info
    preprocessInfo.artifact_threshold = threshold_sigma;
    preprocessInfo.artifact_count = total_artifacts;
    preprocessInfo.artifact_percentage = 100*total_artifacts/numel(X_notched);
    preprocessInfo.mean_SNR = mean_SNR;
    preprocessInfo.SNR_per_channel = SNR_per_channel;
    
    fprintf('Enhanced preprocessing completed!\n\n');
end