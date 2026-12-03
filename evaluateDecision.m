function [newStatus, patientMod] = evaluateDecision(pati, treatment)

reason = pati.getAdmissionReason();

newStatus = pati.getStatus();

if reason.reasonName == "Hydrophobia"
newStatus = patientStatus.Dead; % tee hee

elseif treatment == reason.canonicalAnswer
    newStatus = patientStatus.Recovered;

elseif ismember(treatment, [treatments.Botox, treatments.Painkillers, treatments.Nicotine]) % AI-generated block

    currentStatus = pati.getStatus();

    switch currentStatus
        case patientStatus.Stable
            newStatus = patientStatus.Deteriorating;

        case patientStatus.Deteriorating
            newStatus = patientStatus.Critical;

        case patientStatus.Critical
            newStatus = patientStatus.Dead;

        otherwise
            newStatus = currentStatus;
    end

end

patientMod = pati.setPatientStatus(newStatus); % returns modified copy