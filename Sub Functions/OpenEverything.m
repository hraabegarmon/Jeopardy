function OpenEverything(app)

app.Cat1.Visible='on';
app.Cat2.Visible='on';
app.Cat3.Visible='on';
app.Cat4.Visible='on';
app.Cat5.Visible='on';

app.DoubleJeopardyStartButton.Visible="on";
app.JeopardyStartButton.Visible="on";
app.FinalJeopardyStartButton.Visible="on";
app.FixButtonsandBoxes.Visible="on";

for row = 1:5
    % Loop through columns C1 to C4
    for col = 1:5
        % Generate the component name dynamically
        componentName = sprintf('app.C%dA%d', col, row);

        % Set the Enable property
        set(eval(componentName), 'Visible', 'on');
    end
end

app.TextArea.Visible="off";
app.TextArea.Enable="off";

app.Image.Visible="off";
app.Image.Enable="off";

app.ShowAnswerButton.Visible="off";
app.ShowAnswerButton.Enable="off";
app.NextQuestionButton.Visible="off";
app.Gauge.Visible='off';
app.TestSoundButton.Visible="on";
app.AnswerTimerButton.Visible='off';
end