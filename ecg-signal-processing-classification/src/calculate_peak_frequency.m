function peak_frequency = calculate_peak_frequency(signal, fs)
    
    N = length(signal);
    Y = fft(signal);
    P2 = abs(Y/N);
    P1 = P2(1:N/2+1);
    P1(2:end-1) = 2*P1(2:end-1);
    
    f = fs*(0:(N/2))/N;
    
    [~, idx] = max(P1);
    peak_frequency = f(idx);
end
