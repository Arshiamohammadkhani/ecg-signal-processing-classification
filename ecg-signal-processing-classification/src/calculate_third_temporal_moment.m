function third_temporal_moment = calculate_third_temporal_moment(signal)

    mean_value = mean(signal);
    
    third_temporal_moment = mean((signal - mean_value).^3);
end
