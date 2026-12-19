function total_power = calculate_total_power(signal, fs)
    
    N = length(signal);
    Y = fft(signal);
    P2 = abs(Y/N);
    P1 = P2(1:N/2+1);
    P1(2:end-1) = 2*P1(2:end-1);
    
    total_power = sum(P1.^2);
end
