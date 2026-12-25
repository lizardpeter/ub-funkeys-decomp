if(getTimer() - numStartInterval < this.numDelay)
{
   gotoAndStop("loop");
   play();
}
else
{
   gotoAndStop("hide");
   play();
}
