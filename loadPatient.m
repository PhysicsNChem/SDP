function [newPatient, pCondition] = loadPatient(daysElapsed) % I needed a reason to put daysElapsed in that's why I didn't use makeRandStream


% get time in seconds to use for the RNG


    seedTime = ((daysElapsed + 1) * posixtime(datetime('now', 'TimeZone','UTC'))) + 2; % the + 1 ensures that the Unix time accessor works properly

    stream = RandStream('mt19937ar', 'Seed', seedTime); % Mersenne Twister yay
    
   reasons = enumeration('AdmissionReason');

       %select a random reason
      index = randi(stream, numel(reasons));
      patientCondition = reasons(index); % AdmissionReason in the constructor

      age = randi(stream, patientCondition.ageRange);

      heartRate = randi(stream, patientCondition.heartRateRange);

      bpSys = randi(stream, patientCondition.bpSystolicRange);

      bpDiast = randi(stream, patientCondition.bpDiastolicRange)

      tempRange = patientCondition.temperatureRange;

      temperature = tempRange(1) + rand(stream) * (tempRange(2) - tempRange(1)); % randomly generate a number between 0 and 1, then multiply by the acceptable range, then add to the lowest value  
       
      oxygenLevel = randi(stream, patientCondition.oxygenLevelRange)

newPatient = patient("s", age, heartRate, bpSys, bpDiast, temperature, oxygenLevel, patientCondition);

pCondition = patientCondition.initialStatus;


end