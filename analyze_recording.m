% ANALYZE_RECORDING  Map the notes played in an audio recording.
%
% Asks for a recording and a number of time windows, finds the frequencies
% in each window with a Fourier transform, and plots them as six maps of
% pitch and loudness over time.
%
% Needs the Signal Processing Toolbox (for spectrogram).

audio_file = string(input("Enter the name of the audio file: ", "s"));
nwindows = input("Enter the number of time windows to analyze: ");

[amplitudes, sampling_rate] = load_audio(audio_file);
nwindows = check_windows(nwindows, numel(amplitudes)/sampling_rate);

[frequencies, magnitudes, times] = find_frequencies(amplitudes, sampling_rate, nwindows);
plot_frequencies(frequencies, magnitudes, times, amplitudes, sampling_rate, nwindows);

if menu("Would you like to hear the original audio?", "Yes", "No") == 1
    sound(amplitudes, sampling_rate)
end
