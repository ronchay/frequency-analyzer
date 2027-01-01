% TEST_FIND_FREQUENCIES  Check find_frequencies against tones of known pitch.
%
% Each window lasts half a second, so pitch is resolved to 2 Hz and every
% test tone falls exactly on a bin.

sampling_rate = 44100;
seconds = 4;
nwindows = 8;
t = (0:seconds*sampling_rate - 1).'/sampling_rate;

% One tone: only 440 Hz (A4) should be found, in every window.
[f, m, times] = find_frequencies(sin(2*pi*440*t), sampling_rate, nwindows);
assert(numel(f) == nwindows)
for i = 1:nwindows
    assert(isscalar(f{i}) && abs(f{i} - 440) < 1e-9)
    assert(abs(m{i} - 1) < 1e-9)
end
assert(max(abs(times - (0.25:0.5:3.75))) < 1e-9)

% Two tones: the quieter one should come back at half the loudness.
[f, m] = find_frequencies(sin(2*pi*220*t) + 0.5*sin(2*pi*880*t), sampling_rate, nwindows);
assert(max(abs(f{1} - [220 880])) < 1e-9)
assert(max(abs(m{1} - [1 0.5])) < 1e-6)

% Tones off the piano, and silence, should leave nothing.
f = find_frequencies(sin(2*pi*10*t), sampling_rate, nwindows);
assert(isempty(f{1}) || all(f{1} >= 27.5))
f = find_frequencies(zeros(size(t)), sampling_rate, nwindows);
assert(all(cellfun(@isempty, f)))

disp("All checks passed.")
