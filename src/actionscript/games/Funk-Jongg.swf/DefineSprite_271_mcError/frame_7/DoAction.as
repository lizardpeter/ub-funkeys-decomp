if(getTimer() - numStartInterval < 3000)
{
   gotoAndStop("loop");
   play();
}
else
{
   _parent.g_fXMLGameFinished();
   stop();
}
