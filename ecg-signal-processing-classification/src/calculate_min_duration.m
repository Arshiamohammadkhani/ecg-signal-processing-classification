function min_duration = calculate_min_duration(filtered_signal, threshold)
    crossings = find(filtered_signal >= threshold);
    durations = diff(crossings);
    min_duration = min(durations);
end
