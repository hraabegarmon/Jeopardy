function t = getElapsedTime(resetFlag)
    persistent startTime
    if nargin>0 && resetFlag
        startTime = datetime('now');
    end
    if isempty(startTime)
        startTime = datetime('now');
    end
    t = seconds(datetime('now') - startTime);
end