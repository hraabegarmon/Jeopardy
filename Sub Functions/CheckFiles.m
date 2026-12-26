function CheckFiles(app)
FoundCount=0;
for i=1:height(app.ExcelSheet)
    if ~isempty(app.ExcelSheet.AudioBefore{i})
        files = dir(fullfile("*", app.ExcelSheet.AudioBefore(i)));
        found = ~isempty(files);
        FoundCount=FoundCount+1;
        if ~found
            warning([app.ExcelSheet.AudioBefore{i},' Not Found'])

        end
    end

    if ~isempty(app.ExcelSheet.VisualBefore{i})
        files = dir(fullfile("*", app.ExcelSheet.VisualBefore(i)));
        found = ~isempty(files);
        FoundCount=FoundCount+1;
        if ~found
            warning([app.ExcelSheet.VisualBefore{i},' Not Found'])
        end
    end



end
disp(FoundCount)
end