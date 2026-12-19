function max_frequency = calculate_max_frequency(signal, sampling_frequency)
    power_spectrum = abs(fft(signal)).^2;
    frequency_axis = linspace(0, sampling_frequency/2, length(power_spectrum));
    max_frequency = frequency_axis(end);
end
