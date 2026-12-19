function fractal_dimension = calculate_fractal_dimension(signal)
    N = length(signal);
    R = cumsum(signal - mean(signal));
    S = zeros(1, N);
    Y = zeros(1, N);
    for k = 1:N
        S(k) = max(R(1:k)) - min(R(1:k));
        Y(k) = range(signal(1:k));
    end
    poly_coef = polyfit(log(Y), log(S), 1);
    fractal_dimension = 2 - poly_coef(1);
end
