function nwindows = check_windows(nwindows, duration)
% CHECK_WINDOWS  Ask again until there is at least one window per second.
%
%   nwindows  number of time windows
%   duration  length of the recording (s)

while ~(isscalar(nwindows) && nwindows == floor(nwindows) && nwindows >= duration)
    disp("Error: use a whole number, with at least as many windows as seconds of audio.")
    nwindows = input("Re-enter the number of time windows to analyze: ");
end
end
