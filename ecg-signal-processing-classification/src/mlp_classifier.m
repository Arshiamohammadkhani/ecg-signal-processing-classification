function [accuracy, confusion_matrix] = mlp_classifier(features, hidden_neurons, train_percent, validation_percent)
    % Shuffle the data randomly
    rng('default');
    rng(0);
    shuffled_idx = randperm(size(features, 1));
    features = features(shuffled_idx, :);

    % Extract features and labels
    X = features(:, 1:end-1);
    y = features(:, end); % Keep the labels as they are

    % Convert labels to one-hot encoded representation
    num_classes = numel(unique(y));
    labels_onehot = dummyvar(y);

    % Split the data into training, validation, and test sets
    num_train = round(train_percent * size(features, 1));
    num_validation = round(validation_percent * size(features, 1));
    features_train = X(1:num_train, :);
    labels_train = labels_onehot(1:num_train, :);
    features_validation = X(num_train+1:num_train+num_validation, :);
    labels_validation = labels_onehot(num_train+1:num_train+num_validation, :);
    features_test = X(num_train+num_validation+1:end, :);
    labels_test = labels_onehot(num_train+num_validation+1:end, :);

    % Create and train the MLP classifier
    net = patternnet(hidden_neurons);
    net = train(net, features_train', labels_train');

    % Predict using the trained model
    labels_pred = net(features_test');

    % Convert the one-hot encoded predictions back to class labels
    [~, labels_pred] = max(labels_pred, [], 1);
    labels_pred = labels_pred';

    % Calculate accuracy
    accuracy = sum(labels_pred == y(num_train+num_validation+1:end)) / length(y(num_train+num_validation+1:end));

    % Create confusion matrix
    confusion_matrix = confusionmat(y(num_train+num_validation+1:end), labels_pred);

    % Plot the confusion matrix
    figure;
    imagesc(confusion_matrix);
    title('Confusion Matrix for Test Data');
    xlabel('Predicted Class');
    ylabel('True Class');
    colorbar;
end
