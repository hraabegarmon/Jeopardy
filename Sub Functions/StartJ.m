function StartJ(app) %#ok<INUSD>

DDs=randi(5,2,2);
app.DailyDoubles=[5*DDs(1,1)+DDs(1,2)-5;5*DDs(2,1)+DDs(2,2)-5];
if isscalar(unique(app.DailyDoubles))
    DDs=randi(5,2,2);
    app.DailyDoubles=[5*DDs(1,1)+DDs(1,2)-5;5*DDs(2,1)+DDs(2,2)-5];
end 
for row = 1:5
    % Loop through columns C1 to C4
    for col = 1:5
        % Set the Enable property
        componentName = sprintf('app.C%dA%d', col, row);
        set(eval(componentName), 'Enable', 'on');

        if row==1, Text='200';
        elseif row==2,Text='400';
        elseif row==3,Text='600';
        elseif row==4,Text='800';
        elseif row==5,Text='1000';
        end
        set(eval(componentName), 'Text', Text);
    end
end


[y,Fs] = audioread('IntroSound.mp3');
sound(y, Fs, 16);
pause(10);
end