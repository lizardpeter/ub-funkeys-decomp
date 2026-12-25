function playSounds()
{
   this.i = this.i == 4 ? 1 : ++this.i;
   this["mc_" + i.toString() + "_sfx"].playSound(1);
}
var i = 0;
this.attachMovie("soundfx_mc", "mc_1_sfx", this.getNextHighestDepth()).init("coma_snd", false);
this.attachMovie("soundfx_mc", "mc_2_sfx", this.getNextHighestDepth()).init("BELLTREE_snd", false);
this.attachMovie("soundfx_mc", "mc_3_sfx", this.getNextHighestDepth()).init("CHIMES", false);
this.attachMovie("soundfx_mc", "mc_4_sfx", this.getNextHighestDepth()).init("CHIMES2", false);
