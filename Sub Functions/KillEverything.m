function KillEverything(app)
app.Cat1.Visible='off';
app.Cat2.Visible='off';
app.Cat3.Visible='off';
app.Cat4.Visible='off';
app.Cat5.Visible='off';

app.DoubleJeopardyStartButton.Visible="off";
app.JeopardyStartButton.Visible="off";
app.FinalJeopardyStartButton.Visible="off";
app.FixButtonsandBoxes.Visible="off";

for row = 1:5
    % Loop through columns C1 to C4
    for col = 1:5
        % Generate the component name dynamically
        componentName = sprintf('app.C%dA%d', col, row);

        % Set the Enable property
        set(eval(componentName), 'Visible', 'off');
    end
end


app.TextArea.Visible="on";
app.TextArea.Enable="on";

% app.Image.Visible="on";
% app.Image.Enable="on";

app.ShowAnswerButton.Visible="on";
app.ShowAnswerButton.Enable="on";
app.NextQuestionButton.Visible="on";
app.TestSoundButton.Visible="off";
app.AnswerTimerButton.Visible='on';
app.AnswerTimerButton.Enable='on';
app.NextQuestionButton.Position(1)=10+app.ShowAnswerButton.Position(1)+app.ShowAnswerButton.Position(3);

app.AnswerTimerButton.Position(1)=10+sum(app.NextQuestionButton.Position([1,3]));

Q=1;
end