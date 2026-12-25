newTime = Math.round(getTimer() / 1000);
timeLeft = timeDown - (newTime - currTime);
if(timeLeft <= 0)
{
   time = "00";
   gotoAndPlay(6);
}
else
{
   time = "0" + timeLeft;
}
