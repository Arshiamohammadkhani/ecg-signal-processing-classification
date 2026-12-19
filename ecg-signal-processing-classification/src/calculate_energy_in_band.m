function energy_band = calculate_energy_in_band(signal, frequency_range, sampling_frequency)
    frequency_range_index = frequency_range / (sampling_frequency / 2);
    power_spectrum = abs(fft(signal)).^2;
    energy_band = sum(power_spectrum(frequency_range_index(1):frequency_range_index(2)));
end
