function bandwidth_90 = calculate_bandwidth_90(signal, sampling_frequency)
    power_spectrum = abs(fft(signal)).^2;
    frequency_axis = linspace(0, sampling_frequency/2, length(power_spectrum));
    total_power = sum(power_spectrum);
    cumulative_power = cumsum(power_spectrum);
    index_90 = find(cumulative_power >= 0.9 * total_power, 1, 'first');
    bandwidth_90 = frequency_axis(index_90);
end
