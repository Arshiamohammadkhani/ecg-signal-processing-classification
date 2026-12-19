function relative_power_band = calculate_relative_power_in_band(signal, frequency_range, sampling_frequency)
    frequency_range_index = frequency_range / (sampling_frequency / 2);
    power_spectrum = abs(fft(signal)).^2;
    total_power = sum(power_spectrum);
    relative_power_band = sum(power_spectrum(frequency_range_index(1):frequency_range_index(2))) / total_power;
end
