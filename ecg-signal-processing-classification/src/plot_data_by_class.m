function plot_data_by_class(fea)
    % fea: Matrix containing features and labels
    
    % Separate features and labels from the data matrix
    features = fea(:, 1:end-1);
    labels = fea(:, end);
    
    % Get unique class labels
    unique_labels = unique(labels);
    
    % Create a figure
    figure;
    
    % Determine the number of rows and columns for subplot layout
    num_classes = length(unique_labels);
    num_rows = ceil(sqrt(num_classes));
    num_cols = ceil(num_classes / num_rows);
    
    % Find the data point from each class
    for i = 1:num_classes
        current_class = unique_labels(i);
        class_indices = find(labels == current_class);
        class_data = features(class_indices, :);
        
        % Get the data point for the specified features
        x_feature = class_data(:, 4); % Feature 4 as X-axis
        y_feature = class_data(:, 18); % Feature 18 as Y-axis
        
        % Create subplot
        subplot(num_rows, num_cols, i);
        
        % Plot the data points for the current class
        scatter(x_feature, y_feature, 25, 'filled');
        xlabel(['RMS']);
        ylabel(['MDF']);
        title(['Class ', num2str(current_class)]);

        % Remove ticks from the axes

    end
end
