function median_frequency = calculate_median_frequency(signal, fs)
    
    N = length(signal);
    Y = fft(signal);
    P2 = abs(Y/N);
    P1 = P2(1:N/2+1);
    P1(2:end-1) = 2*P1(2:end-1);
    
    f = fs*(0:(N/2))/N;
    
    cumulative_energy = cumsum(P1);
    median_energy = cumulative_energy(end) / 2;
    [~, idx] = min(abs(cumulative_energy - median_energy));
    median_frequency = f(idx);
end
