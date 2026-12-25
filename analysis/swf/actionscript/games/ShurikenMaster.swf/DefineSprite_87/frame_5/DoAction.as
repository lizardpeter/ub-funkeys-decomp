if(timeRemaining > 0)
{
   timeRemaining--;
   minutes = Math.floor(timeRemaining / 60);
   if(minutes < 10)
   {
      minutes = "0" + String(minutes);
   }
   else
   {
      minutes = String(minutes);
   }
   seconds = timeRemaining % 60;
   if(seconds < 10)
   {
      seconds = "0" + String(seconds);
   }
   else
   {
      seconds = String(seconds);
   }
   time = minutes + ":" + seconds;
   _global.myDarts.timeBonus();
   play();
}
else
{
   gotoAndStop(1);
   _global.myDarts.endLevel();
}
