classdef patientStatus 

    properties
        value % make enum values callable
    end

enumeration
    Stable(1)
    Deteriorating(2)
    Critical(3)
    Recovered(4)
    Dead(0) % lmao
end

methods
    function obj = patientStatus(value)
        obj.value = value;
    end

end

end