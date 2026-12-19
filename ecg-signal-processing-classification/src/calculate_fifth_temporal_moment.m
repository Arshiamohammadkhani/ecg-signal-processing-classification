function fifth_temporal_moment = calculate_fifth_temporal_moment(signal)
    mean_value = mean(signal);
        fifth_temporal_moment = mean((signal - mean_value).^5);
end
