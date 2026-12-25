stop();
Mouse.show();
musicLoop.stop();
displayStory();
clearClickBackground();
if(_nGameMode == 1)
{
   trace("SEND_READY_TO_PLAY");
   storyScreen._visible = false;
   cGamePlugin.sendReadyToGame();
   blnGameOn = false;
}
else
{
   startNewLevel();
   mcWaitingForResponse._visible = false;
}
