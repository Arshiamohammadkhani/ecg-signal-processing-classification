function time_dimension = calculate_time_dimension(signal)
    N = length(signal);
    R = cumsum(signal - mean(signal));
    S = zeros(1, N);
    Y = zeros(1, N);
    for k = 1:N
        S(k) = max(R(1:k)) - min(R(1:k));
        Y(k) = range(signal(1:k));
    end
    poly_coef = polyfit(log(Y), log(S), 1);
    time_dimension = 1 - poly_coef(1);
end
