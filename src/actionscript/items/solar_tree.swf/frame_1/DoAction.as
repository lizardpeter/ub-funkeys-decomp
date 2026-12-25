function playSounds()
{
   if(i)
   {
      mc_sfx_1.playSound(1);
      i = false;
   }
   else
   {
      mc_sfx_2.playSound(1);
      i = true;
   }
}
var i;
this.attachMovie("soundfx_mc", "mc_sfx_1", this.getNextHighestDepth()).init("AIRBIKE");
this.attachMovie("soundfx_mc", "mc_sfx_2", this.getNextHighestDepth()).init("BELLTREE");
