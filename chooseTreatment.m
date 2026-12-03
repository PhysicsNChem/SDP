function selectedTreatment = chooseTreatment(pati) % MATLAB copies the object when transferred to a function unlike Java


fig = uifigure('Name', "Patient Treatment", 'Position', [500 400 400 300], 'Resize', 'off');


allTreatments = transpose(enumeration('treatments')); % had odd dimension errors

correctAnswer = pati.getAdmissionReason().canonicalAnswer();

distractors = allTreatments(allTreatments ~= correctAnswer); % remove the correct answer from the list



stream = makeRandStream();

randomIndices = randperm(stream, length(distractors), 3);

options = [correctAnswer, distractors(randomIndices)];

options = options(randperm(stream, 4));

selectedTreatment = [];

for i = 1:length(options) % [x pos, y pos, width, height]
    uibutton(fig, 'push', 'Text', options(i).treatmentName(), 'Position', [75 175-i*40 250 30], 'ButtonPushedFcn', @(src,event) selectTreatment(options(i)))

    % @(src, event) is a function handle and allows the function to execute later when the button is
    % clicked. Without it, administerTreatment executes immediately when
    % the button is drawn



end

uiwait(fig);

    function selectTreatment(choice)
        selectedTreatment = choice;
        uiresume(fig);
        close(fig);
    end

end