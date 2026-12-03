classdef patient
    %PATIENT Summary of this class goes here
    %  These define the attributes of the patient

    properties (Access = private)
        name string;
        age double; %type safety!
        heartRate double;
        bpSystolic double;
        bpDiastolic double
        temperature double;
        oxygenLevel double;
        admissionReason AdmissionReason;
        status patientStatus;
    end

    methods
        function obj = patient(name, age, heartRate, bpSystolic, bpDiastolic, temperature, oxygenLevel, admissionReason)
            % Construct an instance of this class
            obj.name = name; % kind of like this.name in Java or self.name in Swift
            obj.age = age;
            obj.heartRate = heartRate;
            obj.bpSystolic = bpSystolic;
            obj.bpDiastolic = bpDiastolic;
            obj.temperature = temperature;
            obj.oxygenLevel = oxygenLevel;
            obj.admissionReason = admissionReason;
            obj.status = admissionReason.initialStatus;
        end

        function name = getName(obj)
            name = obj.name;
        end

        function age = getAge(obj)
            age = obj.age;
        end
        function heartRate = getHeartRate(obj)
            heartRate = obj.heartRate;
        end

        function bpSystolic = getBP_Systolic(obj)
            bpSystolic = obj.bpSystolic;
        end

        function bpDiastolic = getBP_Diastolic(obj)
            bpDiastolic = obj.bpDiastolic;
        end

        function temperature = getTemperature(obj)
            temperature = obj.temperature;
        end
        function oxygenLevel = getOxygenLevel(obj)
            oxygenLevel = obj.oxygenLevel;
        end

        function admissionReason = getAdmissionReason(obj)
            admissionReason = obj.admissionReason;
        end

        function status = getStatus(obj)
            status = obj.status;
        end

        function obj = setPatientStatus(obj, newStatus)
            obj.status = newStatus;
        end
    end
end