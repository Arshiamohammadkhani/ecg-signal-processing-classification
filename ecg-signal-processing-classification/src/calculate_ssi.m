function ssi = calculate_ssi(signal)

    ssi = sum(abs(signal).^2);
end
