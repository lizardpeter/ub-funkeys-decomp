function playIt()
{
   glim.play();
   fountain_sfx.playSound(10000);
   for(i = 1; i <= 8; i++)
   {
      eval("fnt" + i).play();
   }
}
function stopIt()
{
   glim.stop();
   fountain_sfx.stopSound();
   for(i = 1; i <= 8; i++)
   {
      eval("fnt" + i).stop();
   }
}
this.attachMovie("soundfx_mc", "fountain_sfx", this.getNextHighestDepth());
this.fountain_sfx.init("gr_sol");
_parent._parent.addSFXSound(fountain_sfx);
