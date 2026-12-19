function shuffled_matrix = shuffle_rows(matrix)
    num_rows = size(matrix, 1);
    random_order = randperm(num_rows);
    shuffled_matrix = matrix(random_order, :);
end
