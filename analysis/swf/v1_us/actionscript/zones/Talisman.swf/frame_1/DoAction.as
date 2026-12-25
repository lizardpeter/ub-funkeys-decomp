function playIt()
{
   CLogger.trace("Hoodwink::playIt: " + this.glimmer_mc);
   this.glimmer_mc.gotoAndPlay(2);
}
function stopIt()
{
   CLogger.trace("Hoodwink::stopIt: ");
   this.glimmer_mc.gotoAndStop(1);
}
stopIt();
