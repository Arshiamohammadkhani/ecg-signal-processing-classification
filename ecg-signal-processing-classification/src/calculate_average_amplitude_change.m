function avg_amp_change = calculate_average_amplitude_change(signal)
    
    differences = diff(signal);
    
    avg_amp_change = mean(abs(differences));
end
