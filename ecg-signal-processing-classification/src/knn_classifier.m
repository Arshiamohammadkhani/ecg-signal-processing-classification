function [accuracy, confusion_matrix] = knn_classifier(features, labels, train_percent)
    % Shuffle the data randomly
    rng('default');
    rng(0);
    shuffled_idx = randperm(size(features, 1));
    features = features(shuffled_idx, :);
    labels = labels(shuffled_idx);

    % Split the data into training and test sets based on train_percent
    num_train = round(train_percent * size(features, 1));
    features_train = features(1:num_train, :);
    labels_train = labels(1:num_train);
    features_test = features(num_train+1:end, :);
    labels_test = labels(num_train+1:end);

    % Create and train the KNN classifier
    knn_model = fitcknn(features_train, labels_train);

    % Predict using the trained model
    labels_pred = predict(knn_model, features_test);

    % Calculate accuracy
    accuracy = sum(labels_pred == labels_test) / length(labels_test);

    % Create confusion matrix
    confusion_matrix = confusionmat(labels_test, labels_pred);

    % Plot the confusion matrix
    figure;
    imagesc(confusion_matrix);
    title('Confusion Matrix for Test Data');
    xlabel('Predicted Class');
    ylabel('True Class');
    colorbar;
end
