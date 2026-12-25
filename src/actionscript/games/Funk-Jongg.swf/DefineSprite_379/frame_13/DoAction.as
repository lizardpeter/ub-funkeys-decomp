if(getTimer() - numStartInterval < this.numDelay)
{
   gotoAndPlay("loop");
}
else
{
   gotoAndPlay("hide");
}
