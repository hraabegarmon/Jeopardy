function [PauseTime]=PlayAudio(Row,Round,Code)
if ~ischar(Row)

    if Round == 1
        if contains(Code,'A1'), FileName='R1C1A1.m4a';
        elseif contains(Code,'A3'), FileName='R1C1A3.m4a';
        elseif contains(Code,'A5'), FileName='R1C1A5.m4a';
        else, FileName='NA';
        end

    elseif Round == 2
        if contains(Code,'A1'), FileName='R2C1A1.m4a';
        elseif contains(Code,'A3'), FileName='R2C1A3.m4a';
        elseif contains(Code,'A4'),FileName='R2C1A4.m4a';
        else, FileName='NA';
        end
    end
    if ~strcmpi(FileName,'NA')
        [y,Fs] = audioread(FileName);
        sound(y, Fs, 16);
        PauseTime=length(y)/Fs;
    else
        PauseTime=0.1;
    end
end
end