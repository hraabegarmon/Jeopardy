function FixTheButtons(app)

W=app.UIFigure.Position(3)*0.115;
L=app.UIFigure.Position(4)*0.111;

Wt=app.UIFigure.Position(3);
Lt=app.UIFigure.Position(4);


%% 
app.LoadaFileButton.Enable=1;
app.JeopardyStartButton.Enable=1;
app.DoubleJeopardyStartButton.Enable=1;
app.FinalJeopardyStartButton.Enable=1;
app.FixButtonsandBoxes.Enable=1;



app.LoadaFileButton.Visible=1;
app.JeopardyStartButton.Visible=1;
app.DoubleJeopardyStartButton.Visible=1;
app.FinalJeopardyStartButton.Visible=1;
app.FixButtonsandBoxes.Visible=1;

X=app.UIFigure.Position(3)*0.25;
Y=app.UIFigure.Position(4)*0.75;
XDif=W*1.1;
YDif=L*1.1;





% Loop through rows A1 to A5
for row = 1:5
    % Loop through columns C1 to C5
    for col = 1:5
        % Generate the component name dynamically
        componentName = sprintf('app.C%dA%d', col, row);
        
        % Calculate the Position(1:2) based on X, Y, XDif, YDif
        newPosition = [X + XDif * (col - 1), Y - YDif * (row - 1)];
        
        % Set the Position property for (1:2) and (3:4)
        set(eval(componentName), 'Position', [newPosition, W, L]);
    end
end


app.Cat1.Position(1:4)=[X,Y+L+20,200,50];
app.Cat2.Position(1:4)=[X+XDif*1,Y+L+20,200,50];
app.Cat3.Position(1:4)=[X+XDif*2,Y+L+20,200,50];
app.Cat4.Position(1:4)=[X+XDif*3,Y+L+20,200,50];
app.Cat5.Position(1:4)=[X+XDif*4,Y+L+20,200,50];

Inc=0.03;
app.LoadaFileButton.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,6*Inc, 0.13,Inc];
app.JeopardyStartButton.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,5*Inc, 0.13,Inc];
app.DoubleJeopardyStartButton.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,4*Inc,.13,Inc];
app.FinalJeopardyStartButton.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,3*Inc,.13,Inc];
app.FixButtonsandBoxes.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,2*Inc,.13,Inc];
app.TestSoundButton.Position= [app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [ .85,Inc*1,.13,Inc];

app.UITable.Position=[ 0 0 app.UIFigure.Position(3)/6, app.UIFigure.Position(4)/4.25];
app.IncorrectButton.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,0.16, 0.08,Inc];
app.CorrectButton.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,0.12, 0.08,Inc];
app.EditField.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,0.00, 0.08,Inc];
app.EditPlayerScoreButton.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,Inc, 0.08,Inc];
app.AutoAdd_Subtract.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,0.08, 0.08,Inc];
app.DropDown.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [1/6,0.20, 0.08,Inc];

app.MedSchoolJeopardyLabel.Position=[app.UIFigure.Position(3:4),app.UIFigure.Position(3:4)].* [2.5/6,5/6, 1/3,1/6];

app.TextArea.Position=[.05*Wt,.35*Lt,0.9*Wt,.65*Lt];
app.ShowAnswerButton.Position=[0.25*Wt,0.15*Lt, 0.5*Wt, 0.1*Lt];
app.Gauge.Position=[0.25*Wt,0.05*Lt, 0.5*Wt, 0.1*Lt];

app.NextQuestionButton.Position(1:2)=[Wt-2*app.NextQuestionButton.Position(3),0];
app.AnswerTimerButton.Position(1:2)=[Wt-1*app.NextQuestionButton.Position(3),0];
app.DailyDoubleDeclareAWagerButton.Position=[0,0,Wt,Lt];

app.NotReadyButton.Position(1:2)=[Wt-app.NotReadyButton.Position(3),Lt-app.NotReadyButton.Position(4)];
app.QueueTextArea.Position(1:2)=[0,Lt-app.QueueTextArea.Position(4)];

end 