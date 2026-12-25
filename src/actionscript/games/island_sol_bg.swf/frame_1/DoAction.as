function playIt()
{
   glim.play();
   fountain_sfx.playSound(10000);
   i = 1;
   while(i <= 8)
   {
      eval("fnt" + i).play();
      i++;
   }
}
function stopIt()
{
   glim.stop();
   fountain_sfx.stopSound();
   i = 1;
   while(i <= 8)
   {
      eval("fnt" + i).stop();
      i++;
   }
}
this.attachMovie("soundfx_mc","fountain_sfx",this.getNextHighestDepth());
this.fountain_sfx.init("gr_sol");
_parent._parent.addSFXSound(fountain_sfx);
