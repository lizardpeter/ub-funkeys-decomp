function gamePause(flag)
{
   if(windowOpen)
   {
      return undefined;
   }
   if(flag == true)
   {
      trace("pause");
      myPause = true;
      Game.bln_pause_game = true;
      timer.stopTimer();
   }
   else
   {
      myPause = false;
      Game.bln_pause_game = false;
      timer.startTimer();
   }
}
