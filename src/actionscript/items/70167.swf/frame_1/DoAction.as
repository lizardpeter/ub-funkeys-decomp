function playSounds()
{
   if(i)
   {
      mc_1_sfx.playSound(1);
      i = false;
   }
   else
   {
      mc_2_sfx.playSound(1);
      i = true;
   }
}
var i;
this.attachMovie("soundfx_mc", "mc_1_sfx", this.getNextHighestDepth()).init("AIRBIKE_snd", false);
this.attachMovie("soundfx_mc", "mc_2_sfx", this.getNextHighestDepth()).init("BELLTREE_snd", false);
