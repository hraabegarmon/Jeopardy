function DoTheDouble(app)
app.DailyDoubleDeclareAWagerButton.Enable="on";
app.DailyDoubleDeclareAWagerButton.Visible="on";

for row = 1:5
    % Loop through columns C1 to C5
    componentName = sprintf('app.Cat%d', row);
    set(eval(componentName), 'Visible', 0);
    for col = 1:5
        % Generate the component name dynamically
        componentName = sprintf('app.C%dA%d', col, row);
        % Set the Position property for (1:2) and (3:4)
        set(eval(componentName), 'Visible', 0);
    end
end


[y, Fs] = audioread('jeopardy-daily-double-sound-effect.mp3');
sound(y(1:100000), Fs, 16);

end

