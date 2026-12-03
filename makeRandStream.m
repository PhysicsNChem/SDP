function stream = makeRandStream()

seedTime = (posixtime(datetime('now', 'TimeZone','UTC'))) + 2; % the + 1 ensures that the Unix time accessor works properly

stream = RandStream('mt19937ar', 'Seed', seedTime); % Mersenne Twister yay


end