function hurst_exponent = calculate_hurst_exponent(signal)
    N = length(signal);
    R = cumsum(signal - mean(signal));
    S = zeros(1, N);
    Y = zeros(1, N);
    for k = 1:N
        S(k) = max(R(1:k)) - min(R(1:k));
        Y(k) = range(signal(1:k));
    end
    poly_coef = polyfit(log(Y), log(S), 1);
    hurst_exponent = poly_coef(1);
end
