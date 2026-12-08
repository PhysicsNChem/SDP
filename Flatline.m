
clc
clear
close all
%Intructions 
instructions = {'FLATLINE', ...
    ' ', ...
    'You are the doctor (green). Treat each patient (blue) correctly.', ...
    ' ', ...
    'W A S D: move the doctor', ...
    'Click the left screen: patient information', ...
    'Click the right screen: vital signs', ...
    'Click the patient: choose a treatment (a toolbox appears)', ...
    'E: pick up the toolbox when you stand next to it, then', ...
    'press E next to the patient to treat them', ...
    ' ', ...
    'Treat 10 patients to win. If a patient dies, you lose.', ...
    'Treatment results appear in the Command Window.', ...
    ' ', ...
    'Close this box to start the game.'};

h = msgbox(instructions, 'How to Play');

uiwait(h); % pause here until the player closes the box
playAgain = true;

while playAgain

% index = 32(row - 1) + column
blank_sprite   = 1;
wall_sprite    = 32*17 + 11;
door_sprite    = 32*9 + 4;
bed_sprite     = 32*8 + 6;
patient_sprite = 32*0 + 26;
doctor_sprite  = 32*3 + 27;
screen_sprite  = 32*10 + 2;
info_sprite    = 32*10 + 2;
toolbox_sprite = 32*6 + 9;

scene = simpleGameEngine('retro_pack.png',16,16,5,[245 241 232]);

% game state variables
daysElapsed = 0;
patientsTreated = 0;
treatmentDecision = false;
toolCollected = false;
gameOver = false;

% interface logic
% do something with the patient
[p, patientCondition] = loadPatient(daysElapsed);

patient_tile = scene.sprites{patient_sprite};
patient_tile(:,:,1) = 45;
patient_tile(:,:,2) = 110;
patient_tile(:,:,3) = 175;

scene.sprites{patient_sprite} = patient_tile;

doctor_tile = scene.sprites{doctor_sprite};
doctor_tile(:,:,1) = 45;
doctor_tile(:,:,2) = 175;
doctor_tile(:,:,3) = 110;

scene.sprites{doctor_sprite} = doctor_tile;

background = blank_sprite * ones(7,7);
background(1,:) = wall_sprite;
background(7,:) = wall_sprite;
background(:,1) = wall_sprite;
background(:,7) = wall_sprite;
background(7,4) = door_sprite;
background(2,4) = bed_sprite;

foreground = blank_sprite * ones(7,7);

patient_row = 2;
patient_col = 4;
foreground(patient_row, patient_col) = patient_sprite;

% prepare for moving the doctor
doctor_row = 4;
doctor_col = 4;
foreground(doctor_row,doctor_col) = doctor_sprite;

screen_row = 2;
screen_col = 6;
info_row = 2;
info_col = 2;

toolbox_row = 0;
toolbox_col = 0;

selectedTreatment = []; % I just learned that MATLAB is dynamically typed so we can give this a null set

% interface logic
while daysElapsed < 10 && ~gameOver

    foreground(screen_row,screen_col) = screen_sprite;
    foreground(info_row,info_col) = info_sprite;
    drawScene(scene,background,foreground)

    figure(scene.my_figure); % bring the game window back to the foreground as this is not done automatically

    mouse_event = waitforbuttonpress; % make the doctor moveable, blocks execution until input is made

    if mouse_event == 1

        key = get(scene.my_figure,'CurrentKey');

        if strcmp(key, 'w') && background(doctor_row - 1, doctor_col) == blank_sprite && foreground(doctor_row - 1, doctor_col) == blank_sprite
            foreground(doctor_row, doctor_col) = blank_sprite;
            foreground(doctor_row - 1, doctor_col) = doctor_sprite;
            doctor_row = doctor_row - 1; % update the current coordinates of doctor

        elseif strcmp(key, 'a') && background(doctor_row, doctor_col - 1) == blank_sprite && foreground(doctor_row, doctor_col - 1) == blank_sprite
            foreground(doctor_row, doctor_col) = blank_sprite;
            foreground(doctor_row, doctor_col - 1) = doctor_sprite;
            doctor_col = doctor_col - 1; % update the current coordinates

        elseif strcmp(key, 's') && background(doctor_row + 1, doctor_col) == blank_sprite && foreground(doctor_row + 1, doctor_col) == blank_sprite
            foreground(doctor_row, doctor_col) = blank_sprite;
            foreground(doctor_row + 1, doctor_col) = doctor_sprite;
            doctor_row = doctor_row + 1; % update the current coordinates

        elseif strcmp(key, 'd') && background(doctor_row, doctor_col + 1) == blank_sprite && foreground(doctor_row, doctor_col + 1) == blank_sprite
            foreground(doctor_row, doctor_col) = blank_sprite;
            foreground(doctor_row, doctor_col + 1) = doctor_sprite;
            doctor_col = doctor_col + 1; % update the current coordinates

        elseif strcmp(key, 'e')

            if manhattanDistance(doctor_row, doctor_col, toolbox_row, toolbox_col) && treatmentDecision && ~toolCollected
                toolCollected = true;
                foreground(toolbox_row, toolbox_col) = blank_sprite;

            elseif manhattanDistance(doctor_row, doctor_col, patient_row, patient_col) && treatmentDecision && toolCollected

                [patientCondition, p] = evaluateDecision(p, selectedTreatment);
                disp(patientCondition)

                if patientCondition == patientStatus.Dead
                    gameOver = true;

                elseif patientCondition == patientStatus.Recovered

                    patientsTreated = patientsTreated + 1;
                    daysElapsed = daysElapsed + 1;

                    % Load the next patient
                    [p, patientCondition] = loadPatient(daysElapsed);

                    % Reset treatment variables
                    treatmentDecision = false;
                    toolCollected = false;
                    selectedTreatment = [];

                    % Reset toolbox location
                    toolbox_row = 0;
                    toolbox_col = 0;

                    disp("Patient recovered! Loading next patient...");
                    disp("Patients treated: " + patientsTreated);

                else
                    toolCollected = false;
                    treatmentDecision = false;
                end
            end
        end

    elseif mouse_event == 0

        cp = get(get(scene.my_image,'Parent'),'CurrentPoint'); % reads the mouse cursor position, stores it as pixel coordinate then converts it to grid indices
        col_clicked = ceil(cp(1,1)/(scene.sprite_width*scene.zoom)); % cp(1,1) is the x-position
        row_clicked = ceil(cp(1,2)/(scene.sprite_height*scene.zoom));

        % Check click for vital signs screen
        if row_clicked == screen_row && col_clicked == screen_col

            h = msgbox({"Heart Rate: " + p.getHeartRate() + " bpm", ...
               "Blood Pressure: " + p.getBP_Systolic() + "/" + p.getBP_Diastolic() + " mmHg", ...
                "Temperature: " + p.getTemperature() + " °C", ...
                "Oxygen Level: " + p.getOxygenLevel() + "%", ...
                }, "Patient Vital Signs");

            txt = findall(h, 'Type', 'Text');
            txt.FontSize = 18; % find all text in the msgbox then increase the fontsize
            h.Position(3:4) = h.Position(3:4) + [200, 65]; % increase msgbox size
            h.Resize = 'on';
            uiwait(h);

        % Check click for patient background info sprite
        elseif row_clicked == info_row && col_clicked == info_col

            h = msgbox({"Name: " + p.getName(), ...
                "Age: " + p.getAge(), ...
                "Admitted For: " + p.getAdmissionReason().reasonName()}, 'Patient Background Information');

            txt = findall(h, 'Type', 'Text');
            txt.FontSize = 18; % find all text in the msgbox then increase the fontsize
            h.Position(3:4) = h.Position(3:4) + [200, 65]; % increase msgbox size
            h.Resize = 'on';
            uiwait(h);

        elseif row_clicked == patient_row && col_clicked == patient_col

            if ~treatmentDecision
                selectedTreatment = chooseTreatment(p);
            end

            if isempty(selectedTreatment) % guard against empty selection
                continue;
            end

            if selectedTreatment == treatments.GIVE_UP
                patientCondition = patientStatus.Dead;
                gameOver = true;

            elseif ~toolCollected && ~treatmentDecision
                treatmentDecision = true;

                while toolbox_row == 0 || ...
                    background(toolbox_row, toolbox_col) ~= blank_sprite || foreground(toolbox_row, toolbox_col) ~= blank_sprite
                    toolbox_row = randi(makeRandStream(), [3, 6]);
                    toolbox_col = randi(makeRandStream(), [2, 6]);
                end

                foreground(toolbox_row, toolbox_col) = toolbox_sprite;
            end
        end
    end
end

if gameOver
    playAgain = gameOverScreen(patientsTreated, false);
else
    playAgain = gameOverScreen(patientsTreated, true);
end
end
