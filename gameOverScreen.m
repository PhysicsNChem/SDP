function playAgain = gameOverScreen(patientsTreated, won)

if won
    message = sprintf('You win!\nPatients successfully treated: %d\n\nWhat would you like to do?', patientsTreated);
    titleText = 'YOU WIN';
else
    message = sprintf('Game Over!\nPatients successfully treated: %d\n\nWhat would you like to do?', patientsTreated);
    titleText = 'GAME OVER';
end

choice = questdlg( ...
    message, ...
    titleText, ...
    'Play Again', ...
    'Quit', ...
    'Play Again');

playAgain = strcmp(choice, 'Play Again');

end
