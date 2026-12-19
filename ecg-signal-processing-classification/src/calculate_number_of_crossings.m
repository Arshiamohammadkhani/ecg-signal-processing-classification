function num_crossings = calculate_number_of_crossings(filtered_signal, threshold)
    crossings = find(filtered_signal >= threshold);
    num_crossings = length(crossings);
end
