function plot_features(fea)
    % fea: Matrix containing features and labels
    
    % Separate features and labels from the data matrix
    features = fea(:, 1:end-1);
    labels = fea(:, end);
    
    % Get the number of features
    num_features = size(features, 2);
    
    % Create a figure
    figure;
    
    % Determine the number of rows and columns for subplot layout
    num_rows = ceil(sqrt(num_features));
    num_cols = ceil(num_features / num_rows);
    
    for i = 1:num_features
        % Create subplot
        subplot(num_rows, num_cols, i);
        
        % Plot the current feature against all other features
        for j = 1:num_features
            if j ~= i
                scatter(features(:, i), features(:, j), 25, labels, 'filled');
                xlabel(['Feature ', num2str(i)]);
                ylabel(['Feature ', num2str(j)]);
                title(['Features ', num2str(i), ' vs ', num2str(j)]);
                colorbar;
                hold on;
            end
        end
    end
    
    hold off;
end
