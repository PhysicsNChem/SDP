% Application 6
% Ian Odell
% variables
mission_id="RBC-214";
medical_supply= "0-negativebloood";
payload_weight= 1.4; %kg
oneway_distance= 42; %km
wind_spd= 31; %km/hr
wind_gust= 43; %km/hr
rainfall= 8; %mm/hr
visibility= 9; %km
lightning_detec= 0; %detected
pred_bat= 38; %percent upon return
air_space= 1; %clear
deliv_zone= 1; %clear
disp("Mission ID:"+mission_id);
disp("Medical supply being delivered:"+medical_supply);
if((payload_weight>1.8||oneway_distance>80))...
        ||(air_space~=1||deliv_zone~=1)...
        ||(wind_spd>45||wind_gust>60||lightning_detec==1)...
        ||(rainfall>25 && visibility<5)...
        ||(pred_bat<25)
    disp("Final mission decision: Misison cancelled")
elseif((wind_spd<=45 && wind_spd>=30||wind_hust<=60 && wind_gust>=45))...
        ||(rainfall<=25 && rainfall>=10)...
        ||(visibility<=6 && pred_bat>=25)
    disp("Final mission decision: Mission approved with caution")
else
    disp("Final mission decision: Mission approved")
end
disp("MEDICAL DRONE PREFLIGHT REPORT")