if(getTimer() - numStartInterval < 3000)
{
   gotoAndPlay("loop");
}
else
{
   _parent.g_fXMLGameFinished();
   stop();
}
