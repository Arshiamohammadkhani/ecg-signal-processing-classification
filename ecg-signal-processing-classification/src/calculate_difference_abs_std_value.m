function diff_abs_std_value = calculate_difference_abs_std_value(signal)
    
    std_value = std(signal);
    
    diff_values = abs(signal - std_value);
    
    diff_abs_std_value = mean(diff_values);
end
