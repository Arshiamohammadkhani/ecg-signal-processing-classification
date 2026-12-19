function mean_frequency = calculate_mean_frequency(signal, fs)
    
    N = length(signal);
    Y = fft(signal);
    P2 = abs(Y/N);
    P1 = P2(1:N/2+1);
    P1(2:end-1) = 2*P1(2:end-1);
    
    f = fs*(0:(N/2))/N;
    
    mean_frequency = sum(f .* P1) / sum(P1);
end
