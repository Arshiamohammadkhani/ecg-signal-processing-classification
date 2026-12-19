function first_burst_amplitude = calculate_first_burst_amplitude(signal, fs)
    
    std_value = std(signal);
    
    threshold = 2 * std_value;
    
    burst_onset = find(signal > threshold, 1, 'first');
    
    first_burst_amplitude = signal(burst_onset);
end
