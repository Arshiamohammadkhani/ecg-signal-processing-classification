function frequency_ratio = calculate_frequency_ratio(signal, fs, freq_range1, freq_range2)
    
    P1 = calculate_spectrum(signal, fs);
    
    f = (0:length(P1)-1)*fs/length(signal);
    
    idx_freq_range1 = find(f >= freq_range1(1) & f <= freq_range1(2));
    idx_freq_range2 = find(f >= freq_range2(1) & f <= freq_range2(2));
    
    amp_freq_range1 = mean(P1(idx_freq_range1));
    amp_freq_range2 = mean(P1(idx_freq_range2));
    
    frequency_ratio = amp_freq_range1 / amp_freq_range2;
end
