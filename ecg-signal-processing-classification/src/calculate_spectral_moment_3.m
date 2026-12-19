function spectral_moment_3 = calculate_spectral_moment_3(signal, fs)
    
    P1 = calculate_spectrum(signal, fs);
    
    f = (0:length(P1)-1)*fs/length(signal);
    spectral_moment_3 = sum((f - calculate_spectral_moment_1(signal, fs)).^3 .* P1) / sum(P1);
end
