function RevealAnswer(app,ButtonActive,event) %#ok<*INUSD>


if app.Round==1
    Row=5*(str2double(ButtonActive(2))-1)+str2double(ButtonActive(4));
    app.AutoAdd_Subtract.Value=event.Source.Text;
elseif app.Round ==2
    Row=5*(str2double(ButtonActive(2))-1)+str2double(ButtonActive(4))+25;
    app.AutoAdd_Subtract.Value=event.Source.Text;
else
    Row=51;
end

if Row==app.DailyDoubles(1) ||Row==app.DailyDoubles(2)
    DoTheDouble(app)
    while app.DailyDoubleDeclareAWagerButton.Enable
        pause(.05)
    end
end

app.NotReadyButton.BackgroundColor='r';
app.NotReadyButton.Text='Not Ready';
serialUpdate(app,"Done");
if isequal(app.ExcelSheet(Row,:).Class{:},'Text')

    app.NotReadyButton.BackgroundColor='g';
    app.NotReadyButton.Text='Ready';
    serialUpdate(app,"Ready");

    app.TextArea.Value=app.ExcelSheet.TextBefore{Row};
    if length(app.ExcelSheet.TextBefore{Row}) > 300
        app.TextArea.FontSize=25;
        TotalTime=120;
    else
        app.TextArea.FontSize=50;
        TotalTime=30;
    end

elseif isequal(app.ExcelSheet(Row,:).Class{:},'Audio')
    KillEverything(app)
    [y,Fs] = audioread(app.ExcelSheet.AudioBefore{Row});
    sound(y, Fs, 16);
    pause(length(y)/Fs)

    app.NotReadyButton.BackgroundColor='g';
    app.NotReadyButton.Text='Ready';
    serialUpdate(app,"Ready");

    app.TextArea.Value='Just Audio';
    TotalTime=30;

elseif isequal(app.ExcelSheet(Row,:).Class{:},'Visual')
elseif isequal(app.ExcelSheet(Row,:).Class{:},'AudioText')
    KillEverything(app)
    [y,Fs] = audioread(app.ExcelSheet.AudioBefore{Row});
    app.TextArea.Value=app.ExcelSheet.TextBefore{Row};
    sound(y, Fs, 16);
    pause(length(y)/Fs)

    app.NotReadyButton.BackgroundColor='g';
    app.NotReadyButton.Text='Ready';
    serialUpdate(app,"Ready");


    TotalTime=30;

elseif isequal(app.ExcelSheet(Row,:).Class{:},'VisualText')


    app.NotReadyButton.BackgroundColor='g';
    app.NotReadyButton.Text='Ready';
    serialUpdate(app,"Ready");

    app.Image.ImageSource=app.ExcelSheet.VisualBefore{Row};
    app.TextArea.Value=app.ExcelSheet.TextBefore{Row};
    KillEverything(app)
    app.Image.Visible=1;
    app.Image.Enable=1;
    Wt=app.UIFigure.Position(3);
    Ht=app.UIFigure.Position(4);
    app.Image.Position=[0.05*Wt,0.25*Ht,0.9*Wt,0.6*Ht];
    app.TextArea.Position=[0.05*Wt,0.85*Ht,0.9*Wt,0.1*Ht];


    app.TextArea.Value=app.ExcelSheet.TextBefore{Row};

    if length(app.ExcelSheet.TextBefore{Row}) > 300
        app.TextArea.FontSize=25;
        TotalTime=120;
    else
        app.TextArea.FontSize=50;
        TotalTime=25;
    end

end

app.NextText=app.ExcelSheet.Answer{Row};


app.Gauge.Visible='on';
KillEverything(app)
app.Gauge.Value=0;

if app.Round==3
    if length(app.ExcelSheet.TextBefore{Row}) > 300
        pause(30);
    else
        pause(15);
    end
    [y,Fs] = audioread('Final Theme.mp3');
    sound(y, Fs, 16);

end
t=tic;

while (app.Gauge.Visible && app.Gauge.Value<100) && app.AnswerTimerButton.Enable

    [msg,NewNumber] = serialUpdate(app);
    if ~isempty(char(msg))
        disp(msg)
        if NewNumber==1
            t=tic;
        end
    end
    pause(.01)

    app.Gauge.Value=min(100,100*toc(t)/TotalTime);
    drawnow()
    if app.Gauge.Value==100
        [y,Fs] = audioread('times-up.mp3');
        sound(y, Fs, 16);
        serialUpdate(app,"Done");
    end
end



% if app.Round~=times-up.mp3
% app.TextArea.Value=app.NextText;
% app.ShowAnswerButton.Enable='off';
% app.Gauge.Visible='off';
% else
% end
% app.IncorrectButton.Enable="on";
app.CorrectButton.Enable="on";

end
