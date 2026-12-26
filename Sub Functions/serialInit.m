function serialInit(app)

% Close and remove any existing serial objects
old = instrfind;
try 
    clear app.SerialObject
catch
end 
if ~isempty(old)
    fclose(old);
    delete(old);
end

% Create new serialport object
app.SerialObject = serialport("COM10",9600);
configureTerminator(app.SerialObject,"LF")
% Clear buffers
flush(app.SerialObject);

end