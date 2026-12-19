function total_energy = calculate_total_energy(signal)
    power_spectrum = abs(fft(signal)).^2;
    total_energy = sum(power_spectrum);
end
