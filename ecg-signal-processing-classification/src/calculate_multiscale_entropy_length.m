function multiscale_entropy_length = calculate_multiscale_entropy_length(signal, max_scale)
    N = length(signal);
    multiscale_entropy = zeros(1, max_scale);
    for scale = 1:max_scale
        window_size = floor(N / scale);
        entropies = zeros(1, scale);
        for i = 1:scale
            start_index = (i - 1) * window_size + 1;
            end_index = i * window_size;
            sub_signal = signal(start_index:end_index);
            entropies(i) = wentropy(sub_signal, 'shannon');
        end
        multiscale_entropy(scale) = mean(entropies);
    end
    [~, max_scale_index] = max(multiscale_entropy);
    multiscale_entropy_length = max_scale_index * (N / max_scale);
end
