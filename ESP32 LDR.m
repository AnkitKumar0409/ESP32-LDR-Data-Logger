a = arduino('COM7', 'ESP32');
configurePin(a, 'A0', 'AnalogInput');
while true
    ldrValue = readVoltage(a, 'A0');
    ldrValue = (ldrValue - 0.1) / 0.8; % Convert to a value between 0 and 1
    disp(ldrValue);
    pause(0.5);
end