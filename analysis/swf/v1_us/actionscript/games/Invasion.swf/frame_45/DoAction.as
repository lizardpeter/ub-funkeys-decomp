numCountDown = 5 - Math.floor((getTimer() - numStartCountDown) / 1000);
if(numCountDown > 0)
{
   strCountDown = "0" + String(numCountDown);
}
else
{
   strCountDown = "00";
}
