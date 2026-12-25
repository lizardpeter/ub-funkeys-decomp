this.onEnterFrame = function()
{
   runTimer();
   cursor._x = currentSpotX = _xmouse;
   cursor._y = currentSpotY = _ymouse;
   if(_nGameMode == 1)
   {
      cGamePlugin.doActionFromStack();
   }
   if(blnGameOn)
   {
      if(_nGameMode == 0)
      {
         moveEnemyFunction();
      }
      if(heroDazeLevel > 0)
      {
         heroDazeLevel -= dazeCountdown;
      }
      controlMouseMovement();
   }
};
