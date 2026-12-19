function reduced_fea = pca_feature_selection(fea, num_components)

    [~, score, ~, ~, explained] = pca(fea(:, 1:end-1));
    
    selected_components = score(:, 1:num_components);
    
    reduced_fea = [selected_components, fea(:, end)];
    
end
