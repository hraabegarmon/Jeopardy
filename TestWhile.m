while 1==1
    msg = serialUpdate(app);
    if ~isempty(msg)
        disp(msg)
    end 
    pause(.01)
    
end 