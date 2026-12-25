this.onEnterFrame = function()
{
   runTimer();
   cursor._x = currentSpotX = _xmouse;
   cursor._y = currentSpotY = _ymouse;
   if(blnGameOn)
   {
      moveEnemyFunction();
      if(heroDazeLevel > 0)
      {
         heroDazeLevel -= dazeCountdown;
      }
      controlMouseMovement();
   }
};
