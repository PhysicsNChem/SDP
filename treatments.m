classdef treatments
    

    properties (SetAccess = immutable)
        treatmentName string;
    end

    enumeration
        Antihistamines("Antihistamines");
        EpiPen("EpiPen");
        Cast("Cast");
        Painkillers("Painkillers");
        Antacids("Antacids");
        Antiemetics("Antiemetics");
        Underlying_Cause("Treat Underlying Cause");
        Paxlovid("Paxlovid");
        GIVE_UP("Give up");
        Tick_Removal("Tick Removal");
        Anticonvulsants("Anticonvulsants")
        Antibacterial("Antibiotics");
        Botox("Botox"); % lmao
        Nicotine("Nicotine patches") % also lmao
    end
    methods
        function obj = treatments(treatmentName)
            obj.treatmentName = treatmentName;
        end
    end
end