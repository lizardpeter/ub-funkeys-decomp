function gamePause(bool)
{
   if(bool)
   {
      grid.Main.getInstance()._cEventManager.broadcastMessage("PRESS_HELP");
   }
   else
   {
      grid.Main.getInstance()._cEventManager.broadcastMessage("PAUSE_FOLSE");
   }
}
grid.Main.getInstance().onInitialize(this);
