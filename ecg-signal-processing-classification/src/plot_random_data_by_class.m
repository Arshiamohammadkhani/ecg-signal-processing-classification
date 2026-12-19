function plot_random_data_by_class(sig, fs)
    % sig: Matrix containing data and class labels
    % fs: Sampling frequency
    
    % Separate data and class labels from the matrix
    data = sig(:, 1:end-1);
    class_labels = sig(:, end);
    
    % Get unique class labels
    unique_labels = unique(class_labels);
    
    % Create a figure
    figure;
    
    % Determine the number of rows and columns for subplot layout
    num_classes = length(unique_labels);
    num_rows = ceil(sqrt(num_classes));
    num_cols = ceil(num_classes / num_rows);
    
    % Find a random data point from each class
    min_val = min(data(:));
    max_val = max(data(:));
    
    for i = 1:num_classes
        current_class = unique_labels(i);
        class_indices = find(class_labels == current_class);
        
        % Randomly select one data point from the current class
        random_index = class_indices(randperm(length(class_indices), 1));
        random_data = data(random_index, :);
        
        % Get the time axis for plotting
        time_axis = (0:(size(random_data, 2) - 1)) / fs;
        
        % Create subplot
        subplot(num_rows, num_cols, i);
        
        % Plot the data points for the current class
        plot(time_axis, random_data);
        xlabel('Time(s)');
        ylabel('Amp(uV)');
        
        % Set the title
        title(['Class ', num2str(current_class)]);
        
        % Set the Y-axis limits to be the same for all subplots
        ylim([min_val, max_val]);
    end
end
