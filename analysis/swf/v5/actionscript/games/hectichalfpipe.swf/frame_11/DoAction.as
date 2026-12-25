stop();
musicLoop1.stop();
eval("musicLoop" + (level - 1)).stop();
eval("musicLoop" + level).stop();
startNewLevel();
displayStory();
clearClickBackground();
if(level == 1)
{
   btnSkipTraining._visible = true;
}
else
{
   btnSkipTraining._visible = false;
}
game_obj._gameReady = false;
