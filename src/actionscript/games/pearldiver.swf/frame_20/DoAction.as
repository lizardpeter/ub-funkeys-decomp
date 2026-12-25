stop();
thisOne.stop();
_quality = "BEST";
okButtonAction = function()
{
};
txtInfoLevel1 = _parent.getMessage("mg_diver3", ["5"]);
if(txtInfoLevel1 == undefined or txtInfoLevel1 == "")
{
   txtInfoLevel1 = "Collect 5 pearls to continue";
}
displayMsg(txtInfoLevel1, 70);
txtTimeBonus = _parent.getMessage("mg_diver2");
if(txtTimeBonus == undefined or txtTimeBonus == "")
{
   txtTimeBonus = "Time Bonus";
}
txtVictory = _parent.getMessage("mg_diver1");
if(txtVictory == undefined or txtVictory == "")
{
   txtVictory = "Great Job! You've collected all the pearls!";
}
loadPuzzleValues();
init();
startNewRound();
