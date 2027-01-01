# Automated Frequency Analyzer

A MATLAB program that reads a recording and maps which notes are played, when, and how loud.

Writing down the music I compose takes days, sometimes weeks. This is the first step toward having a program listen instead.

## How it works

1. `load_audio` reads a `.wav`, `.mp3`, or `.flac` file (1 to 60 seconds) and averages the left and right channels.
2. `find_frequencies` splits the recording into time windows and runs a Fourier transform on each one. It keeps frequencies within a piano's range (27.5 to 4,186 Hz) that are louder than 1% of the loudest in that window.
3. `plot_frequencies` draws six maps: MATLAB's own `spectrogram` on top as a check, and the frequencies found below, over the whole piano, zoomed in, and on a log scale labeled by note.

## Run it

You need MATLAB R2022a or later with the Signal Processing Toolbox.

```matlab
analyze_recording
```

Enter the name of a recording in the same folder, then the number of time windows. Use at least one window per second.

To check the math against tones of known pitch:

```matlab
test_find_frequencies
```

## Choosing the number of windows

A window of T seconds can only tell apart frequencies 1/T Hz apart. Half-second windows resolve 2 Hz, while tenth-of-a-second windows resolve 10 Hz. More windows give finer timing but blurrier pitch, which matters most for low notes, where neighboring keys are only a few hertz apart.

## Limits

- It maps frequencies, not notes on a staff. Overtones show up alongside the note that made them.
- Each window is cut off sharply, so a tone that falls between two bins spreads into its neighbors.

## License

MIT
