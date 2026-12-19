function waveform_length = calculate_waveform_length(signal)
    
    differences = diff(signal);
    
    waveform_length = sum(abs(differences));
end
