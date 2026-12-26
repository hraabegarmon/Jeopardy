function AdjustScore(app,UpDown)
if UpDown==-1
    app.UITable.Data.Scores(find(sum(app.UITable.Data.Names(:,1:6)==app.DropDown.Value(1:6),2)==6))=...
        app.UITable.Data.Scores(find(sum(app.UITable.Data.Names(:,1:6)==app.DropDown.Value(1:6),2)==6))-str2double(app.AutoAdd_Subtract.Value);
elseif UpDown==1
    app.UITable.Data.Scores(find(sum(app.UITable.Data.Names(:,1:6)==app.DropDown.Value(1:6),2)==6))=...
        app.UITable.Data.Scores(find(sum(app.UITable.Data.Names(:,1:6)==app.DropDown.Value(1:6),2)==6))+str2double(app.AutoAdd_Subtract.Value);
end