function iemg = calculate_iemg(signal)
    iemg = sum(abs(signal));
end
