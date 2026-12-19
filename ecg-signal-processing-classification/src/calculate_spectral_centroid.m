function spectral_centroid = calculate_spectral_centroid(signal, sampling_frequency)
    power_spectrum = abs(fft(signal)).^2;
    frequency_axis = linspace(0, sampling_frequency/2, length(power_spectrum));
    spectral_centroid = sum(frequency_axis .* power_spectrum) / sum(power_spectrum);
end
