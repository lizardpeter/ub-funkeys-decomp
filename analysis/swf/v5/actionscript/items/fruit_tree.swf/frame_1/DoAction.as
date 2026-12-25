function playSounds()
{
   switch(String(i))
   {
      case "1":
         i++;
         mc_sfx_1.playSound(1);
         return;
      case "2":
         i++;
         mc_sfx_3.playSound(1);
         return;
      case "3":
         i++;
         mc_sfx_3.playSound(1);
         return;
      case "4":
         i = 1;
         mc_sfx_4.playSound(1);
         return;
      default:
         mc_sfx_4.playSound(1);
         return;
   }
}
var i = 1;
this.attachMovie("soundfx_mc","mc_sfx_1",this.getNextHighestDepth()).init("COMMA");
this.attachMovie("soundfx_mc","mc_sfx_2",this.getNextHighestDepth()).init("BELLTREE");
this.attachMovie("soundfx_mc","mc_sfx_3",this.getNextHighestDepth()).init("CHIMES");
this.attachMovie("soundfx_mc","mc_sfx_4",this.getNextHighestDepth()).init("CHIMES2");
