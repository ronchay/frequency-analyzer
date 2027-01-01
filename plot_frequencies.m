function plot_frequencies(frequencies, magnitudes, times, amplitudes, sampling_rate, nwindows)
% PLOT_FREQUENCIES  Draw six maps of pitch and loudness over time.
%
% Top row: MATLAB's spectrogram, as an independent check.
% Bottom row: the frequencies found by find_frequencies.
% Columns: the whole piano, 0 to 1.5 kHz, and a log scale labeled with notes.

duration = numel(amplitudes)/sampling_rate;
window_length = floor(numel(amplitudes)/nwindows);
overlap = floor(window_length/2);

note_names = ["A0", "A1", "A2", "A3", "A4", "A5", "A6", "A7", "A8"];
note_frequencies = 27.5*2.^(0:8);                    % each octave doubles (Hz)

ranges = {[0.0275 4.1861], [0 1.5], [0.110 1.760]};  % kHz
names = ["Whole Piano", "Zoomed In", "By Note"];

disp("Drawing the figure. This can take about as long as the recording.")
figure

for column = 1:3
    subplot(2, 3, column)
    spectrogram(amplitudes, window_length, overlap, [], sampling_rate, "yaxis");
    style_axes("Spectrogram: " + names(column), "Loudness (dB/Hz)", [-100 -40])

    subplot(2, 3, column + 3)
    hold on
    for i = 1:nwindows
        scatter(times(i)*ones(size(frequencies{i})), frequencies{i}/1000, 5, magnitudes{i}, "filled");
    end
    hold off
    style_axes("Frequencies Found: " + names(column), "Loudness (relative)", [0 1])
end

    function style_axes(plot_title, color_label, color_limits)
        title(plot_title)
        xlabel("Time (s)")
        xlim([0 duration])
        ylim(ranges{column})
        if column == 3
            set(gca, "YScale", "log")
            yticks(note_frequencies/1000)
            yticklabels(note_names)
            ylabel("Note")
        else
            ylabel("Frequency (kHz)")
        end
        bar = colorbar;
        bar.Label.String = color_label;
        clim(color_limits);
    end
end
