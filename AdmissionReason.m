classdef AdmissionReason

    properties (SetAccess = immutable)
        initialStatus patientStatus
        ageRange double
        heartRateRange double
        bpSystolicRange double
        bpDiastolicRange double
        temperatureRange double
        oxygenLevelRange double
        reasonName string
        canonicalAnswer treatments
    end

    
    enumeration %backed enums woah

        ALLERGIC_REACTION(patientStatus.Stable, [18 80], [70 110], [100 140], [60 90], [36 38], [94 100], "Allergic reaction", treatments.Antihistamines)
        ANAPHYLACTIC_SHOCK(patientStatus.Critical, [18 80], [110 160], [60 90], [30 60], [35 38], [85 94], "Anaphylactic shock", treatments.EpiPen)
        BROKEN_BONE(patientStatus.Stable, [5 90], [65 110], [100 150], [60 95], [36 37.5], [96 100], "Fracture", treatments.Cast)
        HEADACHE(patientStatus.Stable, [12 90], [60 100], [100 150], [60 95], [36 37.5], [97 100], "Headache", treatments.Painkillers)
        STOMACH_ACHE(patientStatus.Stable, [5 90], [65 110], [95 145], [55 95], [36 38], [95 100], "Abdominal pain", treatments.Antacids)
        NAUSEA(patientStatus.Stable, [5 90], [65 110], [95 140], [55 90], [36 38], [95 100], "Nausea", treatments.Antiemetics)
        TINNITUS(patientStatus.Stable, [18 90], [60 100], [100 150], [60 95], [36 37.5], [97 100], "Tinnitus", treatments.Underlying_Cause)
        FEVER(patientStatus.Deteriorating, [1 90], [85 130], [95 140], [55 90], [38 40.5], [94 100], "Fever", treatments.Paxlovid)
        HYDROPHOBIA(patientStatus.Critical, [18 80], [110 160], [70 110], [40 70], [36 39], [85 95], "Hydrophobia", treatments.Tick_Removal) % instant death hahahaha
        TICKS(patientStatus.Stable, [5 90], [65 110], [100 145], [60 95], [36 39], [95 100], "Tick infestation", treatments.Tick_Removal)
        SEIZURE(patientStatus.Critical, [18 80], [100 160], [100 170], [60 110], [36 39], [90 100], "Seizure", treatments.Anticonvulsants)
    end

    methods
        function obj = AdmissionReason(status, ageRange, heartRateRange, bpSystolicRange, bpDiastolicRange,temperatureRange, oxygenLevelRange, reasonName, answer)
            obj.initialStatus = status;
            obj.ageRange = ageRange;
            obj.heartRateRange = heartRateRange;
            obj.bpSystolicRange = bpSystolicRange;
            obj.bpDiastolicRange = bpDiastolicRange;
            obj.temperatureRange = temperatureRange;
            obj.oxygenLevelRange = oxygenLevelRange;
            obj.reasonName = reasonName;
            obj.canonicalAnswer = answer;
        end
    end

end