function [frequencies, magnitudes, times] = find_frequencies(amplitudes, sampling_rate, nwindows)
% FIND_FREQUENCIES  List the frequencies present in each time window.
%
%   amplitudes     column of samples
%   sampling_rate  samples per second (Hz)
%   nwindows       number of time windows
%
%   frequencies    1-by-nwindows cell array, frequencies in each window (Hz)
%   magnitudes     1-by-nwindows cell array, loudness of each (0 to 1,
%                  relative to the loudest frequency in that window)
%   times          middle of each window (s)
%
% Each window is transformed on its own, so a window of T seconds can tell
% apart frequencies that are 1/T Hz apart. More windows give finer timing
% but coarser pitch.

LOWEST_NOTE  = 27.5;    % A0, lowest piano key (Hz)
HIGHEST_NOTE = 4186.1;  % C8, highest piano key (Hz)
QUIETEST     = 0.01;    % drop anything below 1% of the loudest

window_length = floor(numel(amplitudes)/nwindows);   % leftover samples are dropped
resolution = sampling_rate/window_length;            % spacing between bins (Hz)

% fft() returns bin 1 at 0 Hz, so bin k sits at (k - 1)*resolution. Only the
% first half is needed, because the second half mirrors it for real signals.
bins = 1:ceil(window_length/2);
bin_frequencies = (bins - 1)*resolution;
on_piano = bin_frequencies >= LOWEST_NOTE & bin_frequencies <= HIGHEST_NOTE;

frequencies = cell(1, nwindows);
magnitudes = cell(1, nwindows);
times = ((1:nwindows) - 0.5)*window_length/sampling_rate;

for i = 1:nwindows
    samples = amplitudes((i - 1)*window_length + (1:window_length));
    spectrum = abs(fft(samples(:).'));
    spectrum = spectrum(bins);

    loudest = max(spectrum);
    if loudest == 0
        continue                                     % silence: nothing to list
    end
    spectrum = spectrum/loudest;

    keep = on_piano & spectrum > QUIETEST;
    frequencies{i} = bin_frequencies(keep);
    magnitudes{i} = spectrum(keep);
end
end
