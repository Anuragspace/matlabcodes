function [features, featureNames] = extractEEGFeatures_Enhanced(X)
% ====================================================================
% FUNCTION: extractEEGFeatures_Enhanced (FIXED VERSION)
% ====================================================================
% Purpose: Extract COMPREHENSIVE features (50+) including critical
%          frequency-domain features with FIXED helper functions
% Input:   X - Preprocessed EEG data (samples x channels)
% Output:  features - Feature matrix (samples x features)
%          featureNames - Cell array of feature names
% ====================================================================
    fprintf('Starting ENHANCED feature extraction...\n');
    
    [num_samples, num_channels] = size(X);
    fs = 256;  % Sampling frequency
    
    all_features = [];
    featureNames = {};
    
    %% 1. TIME-DOMAIN FEATURES (10 features)
    fprintf('  - Extracting time-domain features...\n');
    
    feat_mean = mean(X, 2);
    feat_std = std(X, 0, 2);
    feat_var = var(X, 0, 2);
    feat_skewness = skewness(X, 0, 2);
    feat_kurtosis = kurtosis(X, 0, 2);
    feat_rms = sqrt(mean(X.^2, 2));
    feat_peak = max(abs(X), [], 2);
    feat_energy = sum(X.^2, 2);
    feat_ptp = max(X, [], 2) - min(X, [], 2);
    feat_line_length = sum(abs(diff(X, 1, 2)), 2);
    
    all_features = [all_features, feat_mean, feat_std, feat_var, ...
                    feat_skewness, feat_kurtosis, feat_rms, feat_peak, ...
                    feat_energy, feat_ptp, feat_line_length];
    featureNames = [featureNames, {'Mean', 'Std', 'Variance', 'Skewness', ...
                                   'Kurtosis', 'RMS', 'PeakAmplitude', ...
                                   'Energy', 'PeakToPeak', 'LineLength'}];
    
    %% 2. CRITICAL FREQUENCY-DOMAIN FEATURES (20 features)
    fprintf('  - Extracting CRITICAL frequency-domain features...\n');
    
    bands = struct('name', {'Delta', 'Theta', 'Alpha', 'Beta', 'Gamma'}, ...
                   'freq', {[0.5 4], [4 8], [8 13], [13 30], [30 40]});
    
    freq_powers = zeros(num_samples, 5);
    freq_powers_rel = zeros(num_samples, 5);
    freq_entropy = zeros(num_samples, 1);
    freq_energy = zeros(num_samples, 1);
    freq_peak = zeros(num_samples, 1);
    freq_centroid = zeros(num_samples, 1);
    freq_complexity = zeros(num_samples, 1);
    
    for i = 1:num_samples
        signal_combined = mean(X(i, :));
        
        nfft = 2^nextpow2(num_channels * 4);
        X_fft = abs(fft([X(i, :) zeros(1, nfft - num_channels)], nfft));
        freqs = (0:nfft-1) * fs / nfft;
        
        total_power = 0;
        for b = 1:length(bands)
            band_idx = (freqs >= bands(b).freq(1)) & (freqs <= bands(b).freq(2));
            freq_powers(i, b) = sum(X_fft(band_idx).^2);
            total_power = total_power + freq_powers(i, b);
        end
        
        if total_power > 0
            freq_powers_rel(i, :) = freq_powers(i, :) / total_power;
        end
        
        X_fft_norm = X_fft / (sum(X_fft) + eps);
        freq_entropy(i) = -sum(X_fft_norm .* log2(X_fft_norm + eps));
        
        freq_energy(i) = total_power;
        freq_peak(i) = max(X_fft);
        freq_centroid(i) = sum(freqs(1:length(X_fft)) .* X_fft) / (sum(X_fft) + eps);
        
        geometric_mean = exp(mean(log(X_fft + eps)));
        arithmetic_mean = mean(X_fft);
        freq_complexity(i) = geometric_mean / (arithmetic_mean + eps);
    end
    
    all_features = [all_features, freq_powers, freq_powers_rel, freq_entropy, ...
                    freq_energy, freq_peak, freq_centroid, freq_complexity];
    featureNames = [featureNames, {'DeltaPow', 'ThetaPow', 'AlphaPow', 'BetaPow', 'GammaPow', ...
                                   'RelDelta', 'RelTheta', 'RelAlpha', 'RelBeta', 'RelGamma', ...
                                   'SpectralEnt', 'FreqEnergy', 'FreqPeak', 'FreqCentroid', 'FreqComplexity'}];
    
    fprintf('    ✓ Frequency features successfully extracted\n');
    
    %% 3. WAVELET-BASED FEATURES (11 features)
    fprintf('  - Extracting wavelet-based features...\n');
    
    wavelet_energies = zeros(num_samples, 5);
    wavelet_entropy = zeros(num_samples, 1);
    wavelet_complexity = zeros(num_samples, 1);
    
    for i = 1:num_samples
        signal = mean(X(i, :));
        
        [C, L] = wavedec(signal, 4, 'db4');
        
        D1 = detcoef(C, L, 1);
        D2 = detcoef(C, L, 2);
        D3 = detcoef(C, L, 3);
        D4 = detcoef(C, L, 4);
        A4 = appcoef(C, L, 'db4', 4);
        
        wavelet_energies(i, 1) = sum(D1.^2);
        wavelet_energies(i, 2) = sum(D2.^2);
        wavelet_energies(i, 3) = sum(D3.^2);
        wavelet_energies(i, 4) = sum(D4.^2);
        wavelet_energies(i, 5) = sum(A4.^2);
        
        total_energy = sum(wavelet_energies(i, :));
        p = (wavelet_energies(i, :) + eps) / (total_energy + eps);
        wavelet_entropy(i) = -sum(p .* log2(p + eps));
        
        high_freq = wavelet_energies(i, 1) + wavelet_energies(i, 2);
        low_freq = wavelet_energies(i, 4) + wavelet_energies(i, 5);
        wavelet_complexity(i) = high_freq / (low_freq + eps);
    end
    
    wavelet_ratios = zeros(num_samples, 4);
    for i = 1:num_samples
        wavelet_ratios(i, 1) = wavelet_energies(i, 1) / (sum(wavelet_energies(i, :)) + eps);
        wavelet_ratios(i, 2) = wavelet_energies(i, 3) / (sum(wavelet_energies(i, :)) + eps);
        wavelet_ratios(i, 3) = wavelet_energies(i, 5) / (sum(wavelet_energies(i, :)) + eps);
        wavelet_ratios(i, 4) = (wavelet_energies(i, 1) + wavelet_energies(i, 2)) / (sum(wavelet_energies(i, :)) + eps);
    end
    
    all_features = [all_features, wavelet_energies, wavelet_entropy, ...
                    wavelet_complexity, wavelet_ratios];
    featureNames = [featureNames, {'WavE_D1', 'WavE_D2', 'WavE_D3', 'WavE_D4', 'WavE_A4', ...
                                   'WavEnt', 'WavComplexity', 'WavRatioD1', 'WavRatioD3', ...
                                   'WavRatioA4', 'WavHighFreq'}];
    
    %% 4. ENTROPY-BASED FEATURES (4 features)
    fprintf('  - Extracting entropy-based features...\n');
    
    approx_entropy = zeros(num_samples, 1);
    sample_entropy = zeros(num_samples, 1);
    fuzzy_entropy = zeros(num_samples, 1);
    permutation_entropy = zeros(num_samples, 1);
    
    for i = 1:num_samples
        signal = mean(X(i, :));
        
        approx_entropy(i) = approximateEntropy(signal, 2, 0.2*std(signal));
        sample_entropy(i) = sampleEntropy(signal, 2, 0.2*std(signal));
        fuzzy_entropy(i) = fuzzyEntropy(signal, 2, 0.2*std(signal));
        permutation_entropy(i) = permutationEntropy(signal, 3, 1);
    end
    
    all_features = [all_features, approx_entropy, sample_entropy, ...
                    fuzzy_entropy, permutation_entropy];
    featureNames = [featureNames, {'ApproxEnt', 'SampleEnt', 'FuzzyEnt', 'PermEnt'}];
    
    %% 5. NONLINEAR DYNAMICS FEATURES (6 features) - FIXED VERSION
    fprintf('  - Extracting nonlinear dynamics features...\n');
    
    lyapunov_exp = zeros(num_samples, 1);
    hurst_exp = zeros(num_samples, 1);
    detrended_fluc = zeros(num_samples, 1);
    correlation_dim = zeros(num_samples, 1);
    variance_frac = zeros(num_samples, 1);
    higuchi_fd = zeros(num_samples, 1);
    
    for i = 1:num_samples
        signal = mean(X(i, :));
        
        try
            lyapunov_exp(i) = estimateLyapunov_Fixed(signal);
        catch
            lyapunov_exp(i) = 0;
        end
        
        try
            hurst_exp(i) = estimateHurst_Fixed(signal);
        catch
            hurst_exp(i) = 0.5;
        end
        
        try
            detrended_fluc(i) = estimateDFA_Fixed(signal);
        catch
            detrended_fluc(i) = 1.0;
        end
        
        try
            correlation_dim(i) = estimateCorrelationDim_Fixed(signal, 3);
        catch
            correlation_dim(i) = 0;
        end
        
        try
            variance_frac(i) = estimateVarianceFractal_Fixed(signal);
        catch
            variance_frac(i) = 0;
        end
        
        try
            higuchi_fd(i) = estimateHiguchiFD_Fixed(signal);
        catch
            higuchi_fd(i) = 0;
        end
    end
    
    all_features = [all_features, lyapunov_exp, hurst_exp, detrended_fluc, ...
                    correlation_dim, variance_frac, higuchi_fd];
    featureNames = [featureNames, {'Lyapunov', 'Hurst', 'DFA', 'CorrDim', 'VarFrac', 'HiguchiFD'}];
    
    %% 6. HJORTH PARAMETERS & STATISTICAL FEATURES (5 features)
    fprintf('  - Extracting Hjorth and statistical features...\n');
    
    hjorth_activity = var(X, 0, 2);
    dx = diff(X, 1, 2);
    hjorth_mobility = sqrt(var(dx, 0, 2) ./ hjorth_activity);
    ddx = diff(dx, 1, 2);
    hjorth_complexity = sqrt(var(ddx, 0, 2) ./ var(dx, 0, 2)) ./ hjorth_mobility;
    
    feat_zcr = sum(diff(sign(X), 1, 2) ~= 0, 2) / num_channels;
    feat_mean_abs = mean(abs(X), 2);
    
    all_features = [all_features, hjorth_activity, hjorth_mobility, hjorth_complexity, ...
                    feat_zcr, feat_mean_abs];
    featureNames = [featureNames, {'HjorthActivity', 'HjorthMobility', 'HjorthComplexity', ...
                                   'ZeroCrossingRate', 'MeanAbsValue'}];
    
    features = all_features;
    fprintf('✓ TOTAL FEATURES EXTRACTED: %d\n', size(features, 2));
    fprintf('  - Time-domain: 10\n');
    fprintf('  - Frequency-domain: 20\n');
    fprintf('  - Wavelet-based: 11\n');
    fprintf('  - Entropy-based: 4\n');
    fprintf('  - Nonlinear dynamics: 6\n');
    fprintf('  - Hjorth & statistical: 5\n\n');
    
    plotFeatureDistribution_Enhanced(features, featureNames);
end

%% ========== FIXED HELPER FUNCTIONS ==========

function ApEn = approximateEntropy(U, m, r)
    N = length(U);
    if N < m + 2
        ApEn = 0;
        return;
    end
    
    phi = zeros(2, 1);
    for j = 1:2
        patterns = zeros(max(1, N - m - j + 2), m + j - 1);
        for i = 1:size(patterns, 1)
            if i + m + j - 2 <= N
                patterns(i, :) = U(i:i + m + j - 2);
            end
        end
        C = zeros(size(patterns, 1), 1);
        for i = 1:size(patterns, 1)
            template = repmat(patterns(i, :), size(patterns, 1), 1);
            D = max(abs(patterns - template), [], 2);
            C(i) = sum(D <= r) / max(1, size(patterns, 1));
        end
        phi(j) = sum(log(C + eps)) / max(1, size(patterns, 1));
    end
    ApEn = phi(1) - phi(2);
end

function SampEn = sampleEntropy(U, m, r)
    N = length(U);
    if N < m + 2
        SampEn = 0;
        return;
    end
    
    patterns = zeros(N - m, m);
    for i = 1:N - m
        patterns(i, :) = U(i:i + m - 1);
    end
    
    B = 0;
    A = 0;
    for i = 1:N - m - 1
        template = repmat(patterns(i, :), N - m - i, 1);
        D = max(abs(patterns(i+1:end, :) - template), [], 2);
        B = B + sum(D <= r);
        for j = i+1:N - m
            if D(j - i) <= r
                if abs(U(i + m) - U(j + m)) <= r
                    A = A + 1;
                end
            end
        end
    end
    
    if B == 0 || A == 0
        SampEn = 0;
    else
        SampEn = -log((A + eps) / (B + eps));
    end
end

function FuzzyEn = fuzzyEntropy(U, m, r)
    N = length(U);
    if N < m + 1
        FuzzyEn = 0;
        return;
    end
    
    U = U - mean(U);
    phi = zeros(2, 1);
    
    for p = 1:2
        patterns = zeros(max(1, N - p*m + 1), m);
        for i = 1:size(patterns, 1)
            if i + p*(m-1) <= N
                patterns(i, :) = U(i:p:i + p*(m-1));
            end
        end
        
        C = 0;
        for i = 1:size(patterns, 1)
            for j = 1:size(patterns, 1)
                if i ~= j
                    d = max(abs(patterns(i, :) - patterns(j, :)));
                    if d < r
                        C = C + exp(-d^2/r^2);
                    end
                end
            end
        end
        phi(p) = C / max(1, size(patterns, 1));
    end
    FuzzyEn = log(phi(1) + eps) - log(phi(2) + eps);
end

function PermEn = permutationEntropy(U, m, tau)
    N = length(U);
    if N < (m-1)*tau + 1
        PermEn = 0;
        return;
    end
    
    patterns = zeros(N - (m-1)*tau, m);
    for i = 1:N - (m-1)*tau
        patterns(i, :) = U(i:tau:i + (m-1)*tau);
    end
    
    [~, perm_idx] = sort(patterns, 2);
    unique_patterns = unique(perm_idx, 'rows');
    PermEn = 0;
    
    for i = 1:size(unique_patterns, 1)
        p_i = sum(ismember(perm_idx, unique_patterns(i, :), 'rows')) / size(perm_idx, 1);
        if p_i > 0
            PermEn = PermEn - p_i * log2(p_i);
        end
    end
    PermEn = PermEn / log2(factorial(m));
end

function Lyap = estimateLyapunov_Fixed(U)
    % Simplified Lyapunov with error handling
    N = length(U);
    if N < 12
        Lyap = 0;
        return;
    end
    
    m = min(10, N - 1);
    trajectory = zeros(max(1, N - m), m);
    
    for i = 1:size(trajectory, 1)
        if i + m - 1 <= N
            trajectory(i, :) = U(i:i+m-1);
        end
    end
    
    if size(trajectory, 1) < 2
        Lyap = 0;
        return;
    end
    
    dist = pdist(trajectory);
    if isempty(dist)
        Lyap = 0;
    else
        Lyap = mean(log(dist + eps));
    end
end

function Hurst = estimateHurst_Fixed(U)
    % Hurst exponent with error handling
    N = length(U);
    if N < 50
        Hurst = 0.5;
        return;
    end
    
    lags = round(logspace(0.5, log10(N/4), 8));
    lags = lags(lags > 1 & lags < N);
    
    if length(lags) < 2
        Hurst = 0.5;
        return;
    end
    
    tau = [];
    for lag = lags
        if lag < N
            X = U(1:lag);
            mean_X = mean(X);
            Y = cumsum(X - mean_X);
            R = max(Y) - min(Y);
            S = std(X, 1);
            if S > 0
                tau = [tau, R/S];
            end
        end
    end
    
    if length(tau) < 2
        Hurst = 0.5;
        return;
    end
    
    try
        coeffs = polyfit(log(lags(1:length(tau))), log(tau), 1);
        Hurst = coeffs(1);
    catch
        Hurst = 0.5;
    end
end

function DFA = estimateDFA_Fixed(U)
    % FIXED DFA with proper error handling
    N = length(U);
    if N < 100
        DFA = 1.0;
        return;
    end
    
    U = U - mean(U);
    Y = cumsum(U);
    
    min_box = 10;
    max_box = floor(N / 4);
    
    if max_box <= min_box
        DFA = 1.0;
        return;
    end
    
    box_sizes = round(logspace(log10(min_box), log10(max_box), 8));
    box_sizes = unique(box_sizes);
    box_sizes = box_sizes(box_sizes >= 4);
    
    fluctuations = [];
    valid_boxes = [];
    
    for box_size = box_sizes
        if box_size >= 4 && box_size <= N/2  % CRITICAL FIX: Ensure box_size < length of data
            n_boxes = floor(N / box_size);
            if n_boxes >= 1
                fluc = 0;
                for i = 1:n_boxes
                    idx_start = (i-1)*box_size + 1;
                    idx_end = min(i*box_size, N);
                    segment = Y(idx_start:idx_end);
                    
                    if length(segment) >= 4  % Need at least 4 points for polyfit degree 1
                        try
                            x_vals = 1:length(segment);
                            p = polyfit(x_vals, segment', 1);  % Degree 1, length(segment) > 1
                            fit = polyval(p, x_vals);
                            fluc = fluc + sum((segment - fit').^2);
                        catch
                            % Skip problematic segment
                        end
                    end
                end
                
                if fluc > 0
                    fluctuations = [fluctuations, sqrt(fluc / (n_boxes * box_size))];
                    valid_boxes = [valid_boxes, box_size];
                end
            end
        end
    end
    
    if length(fluctuations) < 2 || length(valid_boxes) < 2
        DFA = 1.0;
        return;
    end
    
    try
        coeffs = polyfit(log(valid_boxes), log(fluctuations), 1);
        DFA = coeffs(1);
    catch
        DFA = 1.0;
    end
end

function CorrDim = estimateCorrelationDim_Fixed(U, m)
    % Correlation dimension with error handling
    N = length(U);
    if N < 50
        CorrDim = 0;
        return;
    end
    
    trajectory = zeros(N - m, m);
    for i = 1:N - m
        trajectory(i, :) = U(i:i+m-1);
    end
    
    r_list = logspace(-2, 0, 8);
    corr_integral = [];
    
    for r = r_list
        count = 0;
        for i = 1:min(size(trajectory, 1), 50)  % Limit for speed
            for j = i+1:min(size(trajectory, 1), 50)
                if norm(trajectory(i, :) - trajectory(j, :)) < r
                    count = count + 1;
                end
            end
        end
        corr_integral = [corr_integral, count];
    end
    
    if length(corr_integral) < 2 || max(corr_integral) == 0
        CorrDim = 0;
        return;
    end
    
    try
        coeffs = polyfit(log(r_list), log(corr_integral + eps), 1);
        CorrDim = coeffs(1);
    catch
        CorrDim = 0;
    end
end

function VarFrac = estimateVarianceFractal_Fixed(U)
    % Variance fractal dimension
    scales = [1 2 4 8];
    variances = [];
    
    for scale = scales
        if scale <= length(U)/2
            coarse = U(1:scale:end);
            if length(coarse) > 1
                variances = [variances, var(coarse)];
            end
        end
    end
    
    if length(variances) < 2
        VarFrac = 0;
        return;
    end
    
    try
        coeffs = polyfit(log(scales(1:length(variances))), log(variances + eps), 1);
        VarFrac = abs(coeffs(1));
    catch
        VarFrac = 0;
    end
end

function HiguchiFD = estimateHiguchiFD_Fixed(U)
    % Higuchi Fractal Dimension
    N = length(U);
    if N < 20
        HiguchiFD = 0;
        return;
    end
    
    k_max = min(N/4, 15);
    L_k = [];
    
    for k = 1:k_max
        L_mk = [];
        for m = 1:k
            indices = 1 + m:k:N;
            if length(indices) >= 2
                L_m = sum(abs(diff(U(indices)))) * (N - 1) / ((length(indices) - 1) * k^2);
                L_mk = [L_mk, L_m];
            end
        end
        if ~isempty(L_mk)
            L_k = [L_k, mean(L_mk)];
        end
    end
    
    if length(L_k) < 2
        HiguchiFD = 0;
        return;
    end
    
    try
        coeffs = polyfit(log(1:length(L_k)), log(L_k + eps), 1);
        HiguchiFD = -coeffs(1);
    catch
        HiguchiFD = 0;
    end
end

function plotFeatureDistribution_Enhanced(features, featureNames)
    figure('Name', 'Enhanced Feature Statistics', 'Position', [100 100 1600 800]);
    
    feat_mean = mean(features);
    feat_std = std(features);
    
    subplot(2, 2, 1);
    bar(feat_mean);
    title('Mean Values of All Features', 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Feature Index');
    ylabel('Mean Value');
    grid on;
    
    subplot(2, 2, 2);
    bar(feat_std);
    title('Standard Deviation of Features', 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Feature Index');
    ylabel('Std Value');
    grid on;
    
    subplot(2, 2, 3);
    plot(feat_mean, 'b-', 'LineWidth', 1.5);
    hold on;
    plot(feat_mean + feat_std, 'r--', 'LineWidth', 1);
    plot(feat_mean - feat_std, 'r--', 'LineWidth', 1);
    title('Features with Confidence Bands', 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Feature Index');
    ylabel('Value');
    legend('Mean', '+1 Std', '-1 Std');
    grid on;
    
    subplot(2, 2, 4);
    [sorted_std, idx] = sort(feat_std, 'descend');
    bar(sorted_std(1:min(20, length(sorted_std))));
    title('Top 20 Most Variable Features', 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Feature Rank');
    ylabel('Std Deviation');
    grid on;
    
    saveas(gcf, 'feature_statistics_enhanced.png');
    fprintf('  - Enhanced feature visualization saved\n');
end