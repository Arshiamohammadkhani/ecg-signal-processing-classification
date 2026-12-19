function log_detector = calculate_log_detector(signal)
    log_power = mean(log(1 + abs(signal).^2)); 
    log_detector = 10 * log10(log_power);
end
