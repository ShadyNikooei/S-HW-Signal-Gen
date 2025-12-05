%%
deviceReader = audioDeviceReader('SampleRate', 44100,'SamplesPerFrame',1024);
disp('Recording...')
audio=[];
tic
while toc<5
    frame = deviceReader();
    audio = [audio;frame];
end
audio = single(audio);
disp('done')
Sample = table(dec2bin(typecast(audio(1:64000),'uint32'),32));

%%
% fs = 44100;
% bit = 16;
% recObj = audiorecorder(fs,bit,1);
% disp('Start speaking...')
% recordblocking(recObj,5);
% disp('Recording end...')
% y = getaudiodata(recObj);