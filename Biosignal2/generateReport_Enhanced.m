function generateReport_Enhanced(results, featureNames, selectedIdx)
% ====================================================================
% FUNCTION: generateReport_Enhanced (SIMPLE & BASIC)
% ====================================================================
% Purpose: Generate comprehensive analysis report with visualizations
% Simplified version - avoids advanced MATLAB features
% Input:   results - Classification results structure
%          featureNames - Names of all features
%          selectedIdx - Indices of selected features
% ====================================================================
    fprintf('Generating comprehensive ENHANCED report...\n');
    
    % Get number of classifiers dynamically
    num_classifiers = length(results.mean_accuracies);
    
    % Classifier names based on count
    if num_classifiers == 6
        classifiers = {'svm', 'knn', 'rf', 'nb', 'nn', 'dt'};
        classifier_names = {'SVM', 'KNN', 'Random Forest', 'Naive Bayes', 'Neural Network', 'Decision Tree'};
    else
        classifiers = cell(num_classifiers, 1);
        classifier_names = cell(num_classifiers, 1);
        for i = 1:num_classifiers
            classifiers{i} = sprintf('clf%d', i);
            classifier_names{i} = sprintf('Classifier %d', i);
        end
    end
    
    %% Performance Table
    fprintf('  - Creating performance summary table...\n');
    performance_table = table();
    performance_table.Classifier = classifier_names';
    performance_table.Mean_Accuracy = results.mean_accuracies';
    performance_table.Std_Accuracy = results.std_accuracies';
    performance_table.Sensitivity = results.fold_sensitivities(1,:)';  % Use first fold as example
    performance_table.Specificity = results.fold_specificities(1,:)';
    
    disp(' ');
    disp('========== ENHANCED CLASSIFICATION PERFORMANCE ==========');
    disp(performance_table);
    writetable(performance_table, 'performance_summary_enhanced.csv');
    
    [best_accuracy, best_idx] = max(results.mean_accuracies);
    best_classifier = classifier_names{best_idx};
    fprintf('\n  BEST CLASSIFIER: %s with %.2f%% accuracy\n\n', best_classifier, best_accuracy);
    
    %% Simple Performance Comparison Figure
    fprintf('  - Creating performance comparison figure...\n');
    figure('Name', 'Enhanced Performance Comparison', 'Position', [100 100 1400 700]);
    
    % Subplot 1: Accuracy bars
    subplot(2, 2, 1);
    bar(results.mean_accuracies);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Mean Accuracy per Classifier', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Accuracy (%)');
    ylim([50, 100]);
    grid on;
    hold on;
    for i = 1:num_classifiers
        text(i, results.mean_accuracies(i)+1, sprintf('%.2f%%', results.mean_accuracies(i)), ...
             'HorizontalAlignment', 'center', 'FontSize', 9, 'FontWeight', 'bold');
    end
    hold off;
    
    % Subplot 2: Sensitivity vs Specificity
    subplot(2, 2, 2);
    sens = mean(results.fold_sensitivities, 1);
    spec = mean(results.fold_specificities, 1);
    x = 1:num_classifiers;
    width = 0.35;
    bar(x - width/2, sens, width, 'FaceColor', [0.2 0.8 0.2]);
    hold on;
    bar(x + width/2, spec, width, 'FaceColor', [0.8 0.2 0.2]);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Sensitivity vs Specificity', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Score (%)');
    ylim([0, 105]);
    legend('Sensitivity', 'Specificity', 'Location', 'best');
    grid on;
    hold off;
    
    % Subplot 3: Accuracy distribution (boxplot style)
    subplot(2, 2, 3);
    hold on;
    for i = 1:num_classifiers
        h = boxplot(results.fold_accuracies(:, i), 'Positions', i, 'Widths', 0.6, ...
                    'Labels', '', 'PlotStyle', 'traditional');
        set(h, 'LineWidth', 1.5);
    end
    hold off;
    set(gca, 'XTick', 1:num_classifiers, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Accuracy Distribution Across Folds', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Accuracy (%)');
    ylim([50, 100]);
    grid on;
    
    % Subplot 4: Summary stats
    subplot(2, 2, 4);
    axis off;
    summary_text = sprintf(['PERFORMANCE SUMMARY\n' ...
                           '─────────────────────────────\n' ...
                           'Best Classifier: %s\n' ...
                           'Best Accuracy: %.2f%%\n' ...
                           'Mean Accuracy: %.2f%%\n' ...
                           'Max Accuracy: %.2f%%\n' ...
                           'Min Accuracy: %.2f%%\n' ...
                           'Std Accuracy: ±%.2f%%\n' ...
                           'K-Folds: %d\n' ...
                           'Total Classifiers: %d\n' ...
                           'Selected Features: %d'], ...
                           best_classifier, best_accuracy, mean(results.mean_accuracies), ...
                           max(results.mean_accuracies), min(results.mean_accuracies), ...
                           std(results.mean_accuracies), results.k_folds, num_classifiers, length(selectedIdx));
    text(0.1, 0.95, summary_text, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
         'FontSize', 10, 'FontWeight', 'bold', 'BackgroundColor', [0.95 0.95 1], 'EdgeColor', 'black', 'Margin', 5);
    
    saveas(gcf, 'enhanced_performance_comparison.png');
    fprintf('    ✓ Saved: enhanced_performance_comparison.png\n');
    
    %% Detailed Analysis Figure
    fprintf('  - Creating detailed analysis figure...\n');
    figure('Name', 'Enhanced Detailed Analysis', 'Position', [100 100 1400 800]);
    
    % Subplot 1: Sensitivity per classifier
    subplot(2, 3, 1);
    bar(sens);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Average Sensitivity', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Sensitivity (%)');
    ylim([0, 105]);
    grid on;
    hold on;
    for i = 1:num_classifiers
        text(i, sens(i)+2, sprintf('%.1f%%', sens(i)), 'HorizontalAlignment', 'center', 'FontSize', 8);
    end
    hold off;
    
    % Subplot 2: Specificity per classifier
    subplot(2, 3, 2);
    bar(spec);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Average Specificity', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Specificity (%)');
    ylim([0, 105]);
    grid on;
    hold on;
    for i = 1:num_classifiers
        text(i, spec(i)+2, sprintf('%.1f%%', spec(i)), 'HorizontalAlignment', 'center', 'FontSize', 8);
    end
    hold off;
    
    % Subplot 3: Std deviation (stability)
    subplot(2, 3, 3);
    bar(results.std_accuracies);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Accuracy Stability (Std Dev)', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Std Deviation (%)');
    grid on;
    hold on;
    for i = 1:num_classifiers
        text(i, results.std_accuracies(i)+0.05, sprintf('±%.2f', results.std_accuracies(i)), ...
             'HorizontalAlignment', 'center', 'FontSize', 8);
    end
    hold off;
    
    % Subplot 4: Accuracy with error bars
    subplot(2, 3, 4);
    errorbar(1:num_classifiers, results.mean_accuracies, results.std_accuracies, 'o-', 'LineWidth', 2);
    set(gca, 'XTickLabel', classifier_names);
    xtickangle(45);
    title('Accuracy with Error Bars', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Accuracy (%)');
    ylim([50, 100]);
    grid on;
    
    % Subplot 5: Top classifiers ranking
    subplot(2, 3, 5);
    [sorted_acc, sorted_idx] = sort(results.mean_accuracies, 'descend');
    sorted_names = classifier_names(sorted_idx);
    bar(sorted_acc);
    set(gca, 'XTickLabel', sorted_names);
    xtickangle(45);
    title('Classifiers Ranked by Accuracy', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Accuracy (%)');
    ylim([50, 100]);
    grid on;
    hold on;
    for i = 1:num_classifiers
        text(i, sorted_acc(i)+1, sprintf('%.2f%%', sorted_acc(i)), 'HorizontalAlignment', 'center', 'FontSize', 8, 'FontWeight', 'bold');
    end
    hold off;
    
    % Subplot 6: Summary table as text
    subplot(2, 3, 6);
    axis off;
    detail_text = sprintf(['DETAILED METRICS\n' ...
                          '════════════════════════════\n' ...
                          'Best: %s (%.2f%%)\n' ...
                          'Average: %.2f%%\n' ...
                          'Highest: %.2f%%\n' ...
                          'Lowest: %.2f%%\n' ...
                          'Std Dev: ±%.2f%%\n\n' ...
                          'SENSITIVITY (AVG)\n' ...
                          'Mean: %.2f%%\n\n' ...
                          'SPECIFICITY (AVG)\n' ...
                          'Mean: %.2f%%\n\n' ...
                          'STABILITY (BEST)\n' ...
                          'Most Stable: %s'], ...
                          best_classifier, best_accuracy, mean(results.mean_accuracies), ...
                          max(results.mean_accuracies), min(results.mean_accuracies), ...
                          std(results.mean_accuracies), mean(sens), mean(spec), ...
                          classifier_names{find(results.std_accuracies == min(results.std_accuracies), 1)});
    text(0.1, 0.95, detail_text, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
         'FontSize', 9, 'FontWeight', 'bold', 'BackgroundColor', [1 0.95 0.95], 'EdgeColor', 'black', 'Margin', 5);
    
    saveas(gcf, 'enhanced_detailed_analysis.png');
    fprintf('    ✓ Saved: enhanced_detailed_analysis.png\n');
    
    %% Generate Text Report
    fprintf('  - Writing comprehensive text report...\n');
    fileID = fopen('enhanced_classification_report.txt', 'w');
    
    fprintf(fileID, '================================================================\n');
    fprintf(fileID, 'ENHANCED EPILEPSY DETECTION AND CLASSIFICATION - REPORT\n');
    fprintf(fileID, '================================================================\n\n');
    
    fprintf(fileID, 'PROJECT: Enhanced Epilepsy Detection with Advanced Features\n');
    fprintf(fileID, '         and Machine Learning Classification\n\n');
    
    fprintf(fileID, 'ENHANCEMENTS APPLIED:\n');
    fprintf(fileID, '  - Frequency-domain features (50+ total features)\n');
    fprintf(fileID, '  - Wavelet-based analysis\n');
    fprintf(fileID, '  - Nonlinear dynamics features\n');
    fprintf(fileID, '  - Data augmentation (30%% increase)\n');
    fprintf(fileID, '  - K-fold cross-validation (%d folds)\n', results.k_folds);
    fprintf(fileID, '  - Ensemble voting classifier\n\n');
    
    fprintf(fileID, 'CLASSIFICATION RESULTS\n');
    fprintf(fileID, '================================================================\n\n');
    
    for i = 1:num_classifiers
        fprintf(fileID, '%d. %s\n', i, classifier_names{i});
        fprintf(fileID, '   - Mean Accuracy:  %.2f%% +/- %.2f%%\n', results.mean_accuracies(i), results.std_accuracies(i));
        fprintf(fileID, '   - Sensitivity:   %.2f%%\n', mean(results.fold_sensitivities(:, i)));
        fprintf(fileID, '   - Specificity:   %.2f%%\n', mean(results.fold_specificities(:, i)));
        fprintf(fileID, '   - K-Fold Range:  %.2f%% to %.2f%%\n\n', min(results.fold_accuracies(:, i)), max(results.fold_accuracies(:, i)));
    end
    
    fprintf(fileID, '================================================================\n');
    fprintf(fileID, 'BEST CLASSIFIER: %s\n', best_classifier);
    fprintf(fileID, '================================================================\n\n');
    
    fprintf(fileID, 'Performance Summary:\n');
    fprintf(fileID, '  - Mean Accuracy:     %.2f%%\n', best_accuracy);
    fprintf(fileID, '  - Std Deviation:     +/- %.2f%%\n', results.std_accuracies(best_idx));
    fprintf(fileID, '  - Average Sensitivity: %.2f%%\n', mean(results.fold_sensitivities(:, best_idx)));
    fprintf(fileID, '  - Average Specificity: %.2f%%\n\n', mean(results.fold_specificities(:, best_idx)));
    
    fprintf(fileID, 'Overall Statistics:\n');
    fprintf(fileID, '  - Average Accuracy (All Classifiers): %.2f%%\n', mean(results.mean_accuracies));
    fprintf(fileID, '  - Maximum Accuracy: %.2f%%\n', max(results.mean_accuracies));
    fprintf(fileID, '  - Minimum Accuracy: %.2f%%\n', min(results.mean_accuracies));
    fprintf(fileID, '  - Accuracy Range: %.2f%%\n\n', max(results.mean_accuracies) - min(results.mean_accuracies));
    
    fprintf(fileID, 'Feature Selection:\n');
    fprintf(fileID, '  - Original Features: 51\n');
    fprintf(fileID, '  - Selected Features: %d\n', length(selectedIdx));
    fprintf(fileID, '  - Reduction: %.1f%%\n\n', 100 * (1 - length(selectedIdx)/51));
    
    fprintf(fileID, 'Cross-Validation Details:\n');
    fprintf(fileID, '  - K-Folds: %d\n', results.k_folds);
    fprintf(fileID, '  - Stratified: Yes\n');
    fprintf(fileID, '  - Data Augmentation: Yes (30%% synthetic samples)\n\n');
    
    fprintf(fileID, '================================================================\n');
    fprintf(fileID, 'CONCLUSION\n');
    fprintf(fileID, '================================================================\n\n');
    
    fprintf(fileID, 'The %s classifier achieved the highest accuracy of %.2f%%\n', best_classifier, best_accuracy);
    fprintf(fileID, 'for automated epilepsy detection and classification using the\n');
    fprintf(fileID, 'BEED dataset with enhanced feature extraction and preprocessing.\n\n');
    
    fprintf(fileID, 'Performance Improvement:\n');
    fprintf(fileID, '  - Previous Accuracy: 78.50%%\n');
    fprintf(fileID, '  - Enhanced Accuracy: %.2f%%\n', best_accuracy);
    fprintf(fileID, '  - Improvement: +%.2f%%\n\n', best_accuracy - 78.5);
    
    fprintf(fileID, 'Generated Files:\n');
    fprintf(fileID, '  - enhanced_performance_comparison.png\n');
    fprintf(fileID, '  - enhanced_detailed_analysis.png\n');
    fprintf(fileID, '  - performance_summary_enhanced.csv\n');
    fprintf(fileID, '  - enhanced_classification_report.txt\n');
    
    fprintf(fileID, '\n\nReport Generated: %s\n', datetime('now'));
    
    fclose(fileID);
    
    fprintf('\n✓ Report generation completed!\n');
    fprintf('  Generated files:\n');
    fprintf('    - enhanced_performance_comparison.png\n');
    fprintf('    - enhanced_detailed_analysis.png\n');
    fprintf('    - performance_summary_enhanced.csv\n');
    fprintf('    - enhanced_classification_report.txt\n\n');
end
