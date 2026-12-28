
function windowed_signal = windowing(signal, window_size, hop_ratio)
    % WINDOWING Divides a signal into fixed-length overlapping windows.
    %
    % hop_ratio:
    %   1.0 = no overlap
    %   0.5 = 50% overlap
    %   0.25 = 75% overlap
    %
    % Output:
    %   Each column represents one window.

    % Validate inputs
    validateattributes(signal, {'numeric'}, ...
        {'vector', 'nonempty', 'real', 'finite'});

    validateattributes(window_size, {'numeric'}, ...
        {'scalar', 'real', 'finite', 'positive', 'integer'});

    validateattributes(hop_ratio, {'numeric'}, ...
        {'scalar', 'real', 'finite', 'positive', '<=', 1});

    % Convert signal to a column vector
    signal = signal(:);

    % Calculate window and hop lengths
    window_length = window_size;
    hop_length = max(1, round(window_length * hop_ratio));

    % Check signal length
    if numel(signal) < window_length
        error('windowing:SignalTooShort', ...
            'Signal length must be at least equal to window_size.');
    end

    % Calculate number of complete windows
    num_windows = floor((numel(signal) - window_length) / hop_length) + 1;

    % Preallocate output
    windowed_signal = zeros(window_length, num_windows);

    % Extract windows
    for i = 1:num_windows
        start_index = (i - 1) * hop_length + 1;
        end_index = start_index + window_length - 1;

        windowed_signal(:, i) = signal(start_index:end_index);
    end
end
