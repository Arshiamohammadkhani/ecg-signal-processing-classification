function power_ratio = calculate_power_ratio(signal, low_freq_range, high_freq_range, sampling_frequency)
    low_freq_range_index = low_freq_range / (sampling_frequency / 2);
    high_freq_range_index = high_freq_range / (sampling_frequency / 2);
    power_spectrum = abs(fft(signal)).^2;
    power_ratio = sum(power_spectrum(low_freq_range_index(1):low_freq_range_index(2))) / sum(power_spectrum(high_freq_range_index(1):high_freq_range_index(2)));
end
