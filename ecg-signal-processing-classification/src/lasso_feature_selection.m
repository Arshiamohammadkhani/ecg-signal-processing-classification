function reduced_features = lasso_feature_selection(features, labels, num_components)
    rng('default'); % For reproducibility
    mdl = fitrlinear(features, labels, 'Learner', 'leastsquares', 'Regularization', 'lasso');
    
    [~, idx] = sort(abs(mdl.Beta), 'descend');
    important_features_idx = idx(1:num_components);
    
    reduced_features = features(:, important_features_idx);
end
