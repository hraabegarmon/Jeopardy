function StartApp(app)


app.Cat1.Text='';
app.Cat2.Text='';
app.Cat3.Text='';
app.Cat4.Text='';
app.Cat5.Text='';
% Loop through rows A1 to A5
for row = 1:5
    % Loop through columns C1 to C4
    for col = 1:5
        % Generate the component name dynamically
        componentName = sprintf('app.C%dA%d', col, row);
        
        % Set the background color
        set(eval(componentName), 'BackgroundColor', [0.5 0.5 0.5]);
        
        % Set the font size
        set(eval(componentName), 'FontSize', 20);
        
        % Set the Enable property
        set(eval(componentName), 'Enable', 'off');
    end
end

app.Image.ImageSource="";

app.CorrectButton.Enable="off";
%app.IncorrectButton.Enable="off";
Names=['Team 1';'Team 2';'Team 3';'Team 4';'Team 5'];
Scores=zeros(5,1);
T=table(Names,Scores);
app.UITable.Data=T;
app.DropDown.Value(1:3)

app.TextArea.Visible="off";
app.TextArea.Enable="off";

app.Image.Visible="off";
app.Image.Enable="off";

app.Gauge.Visible='off';

app.ShowAnswerButton.Visible="off";
app.ShowAnswerButton.Enable="off";
app.NextQuestionButton.Visible="off";
app.AnswerTimerButton.Visible='off';

app.JeopardyStartButton.Enable=0;
app.DoubleJeopardyStartButton.Enable=0;
app.FinalJeopardyStartButton.Enable=0;
end