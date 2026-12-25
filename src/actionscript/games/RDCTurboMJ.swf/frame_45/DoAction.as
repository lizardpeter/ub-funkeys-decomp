numCountDown = nStartCount - Math.floor((getTimer() - numStartCountDown) / 1000);
if(numCountDown > 0)
{
   if(String(numCountDown).length == 1)
   {
      strCountDown = "0" + String(numCountDown);
   }
   else
   {
      strCountDown = String(numCountDown);
   }
}
else
{
   strCountDown = "";
}
CLogger.trace("JONGG " + numCountDown);
