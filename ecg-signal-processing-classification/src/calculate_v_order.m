function v_order = calculate_v_order(signal, v)
        mean_value = mean(signal);
    
    v_order = mean(abs(signal - mean_value).^v)^(1/v);
end
