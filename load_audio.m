function [amplitudes, sampling_rate] = load_audio(audio_file)
% LOAD_AUDIO  Read a recording and mix it down to one channel.
%
%   audio_file     name of a .wav, .mp3, or .flac file, 1 to 60 s long
%   amplitudes     column of samples, from -1 to 1
%   sampling_rate  samples per second (Hz)
%
% Asks for another file if this one can't be used.

while true
    if ~endsWith(lower(audio_file), [".wav", ".mp3", ".flac"])
        disp("Error: unsupported format. Please use a .wav, .mp3, or .flac file.")
    elseif ~isfile(audio_file)
        disp("Error: that file was not found.")
    else
        [amplitudes, sampling_rate] = audioread(audio_file);
        amplitudes = mean(amplitudes, 2);               % average left and right
        duration = numel(amplitudes)/sampling_rate;     % samples/(samples/s) = s
        if duration >= 1 && duration <= 60
            return
        end
        disp("Error: the recording must be between 1 and 60 seconds long.")
    end
    audio_file = string(input("Re-enter the name of the audio file: ", "s"));
end
end
