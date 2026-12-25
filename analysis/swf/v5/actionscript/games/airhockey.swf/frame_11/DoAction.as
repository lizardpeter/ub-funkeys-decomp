function gamePause(__flag)
{
   if(__flag)
   {
      _smcGUIManager._smcGamePanel._bGamePaused = true;
      _smcGUIManager._smcGamePanel.pauseGame();
   }
   else
   {
      _smcGUIManager._smcGamePanel.unpauseGame();
   }
}
stop();
var globalSound = new Sound(this);
if(_parent != undefined)
{
   airhockey.Main.getInstance().onInitialize(this);
}
