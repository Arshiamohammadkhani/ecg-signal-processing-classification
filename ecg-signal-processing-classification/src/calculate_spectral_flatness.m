function spectral_flatness = calculate_spectral_flatness(signal)
    power_spectrum = abs(fft(signal)).^2;
    geometric_mean = exp(mean(log(power_spectrum)));
    arithmetic_mean = mean(power_spectrum);
    spectral_flatness = geometric_mean / arithmetic_mean;
end
