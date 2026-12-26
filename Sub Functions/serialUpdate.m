function [msg,NewNumber] = serialUpdate(app,cmd)

msg = "";
NewNumber=0;
% Send command if provided
if nargin > 1 && ~isempty(cmd)
    if ~contains(cmd,'Not',IgnoreCase=true)
        app.IntheQueue=nan(5,1);
        app.QueueTextArea.Value="";
        app.CurrentlyAnswering=[];
    end
    writeline(app.SerialObject, cmd);
end



% Wait briefly for incoming data
if app.SerialObject.NumBytesAvailable > 0
    msg = read(app.SerialObject, app.SerialObject.NumBytesAvailable, "char");
    flush(app.SerialObject);
    num = regexp(msg, ' (\d)', 'tokens');
    if ~isempty(num)
        if ~contains(app.NotReadyButton.Text,'Not','IgnoreCase',true)

            num = str2double(num{1});   % converts to numeric 3
        
            if isempty(find(~isnan(app.IntheQueue), 1)) && ~max(ismember(app.IntheQueue,num))
                app.IntheQueue(1)=num;
                disp(num+ " is first")
                NewNumber=1;
                app.CurrentlyAnswering=num;
                try
                app.DropDown.Value="Team "+num;
                catch 
                    Q=1;
                end 
              
            elseif sum(isnan(app.IntheQueue))>.5 && ~max(ismember(app.IntheQueue,num))
                app.IntheQueue(sum(~isnan(app.IntheQueue))+1)=num;
                disp(num+ " is the the queue")
                NewNumber=1;
            elseif max(ismember(app.IntheQueue,2))
                disp('DoubleBuzz')
            else
                disp('All People Buzzed')
            end
            app.QueueTextArea.Value="Team "+app.IntheQueue;


        end
    end
    %disp(msg)
end
% Flush old data


end