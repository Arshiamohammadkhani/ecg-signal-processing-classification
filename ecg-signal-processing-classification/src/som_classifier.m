function [accuracy, confusion_matrix] = som_classifier(fea, grid_size, num_epochs)

    % Extract features and labels from the data matrix
    features = fea(:, 1:end-1);
    labels = fea(:, end);

    % Convert labels to categorical format
    categorical_labels = categorical(labels);

    % Normalize the features to the range [0, 1]
    normalized_features = normalize(features);

    % Create and train the SOM
    som_net = selforgmap(grid_size);
    som_net = train(som_net, normalized_features');

    % Find the best matching units (BMUs) for each data point
    bmu_indices = vec2ind(som_net(normalized_features'));

    % Assign labels to the BMUs
    bmu_labels = categorical_labels(bmu_indices);

    % Compute the confusion matrix
    confusion_matrix = confusionmat(categorical_labels, bmu_labels);

    % Compute accuracy
    accuracy = mean(categorical_labels == bmu_labels);

    % Plot the confusion matrix
    figure;
    heatmap(confusion_matrix);
    title('Confusion Matrix');

end
