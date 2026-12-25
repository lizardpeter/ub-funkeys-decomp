function clickOnKey(__key)
{
   trace("Organ::clickOnKey: " + __key);
   if(__key == undefined || __key == "")
   {
      return;
   }
   clearInterval(playInt);
   switch(__key)
   {
      case "a":
         this.soundfx1_mc.playSound(1);
         break;
      case "b":
         this.soundfx3_mc.playSound(1);
         break;
      case "c":
         this.soundfx1_mc.playSound(1);
         break;
      case "d":
         this.soundfx2_mc.playSound(1);
         break;
      case "e":
         this.soundfx2_mc.playSound(1);
         break;
      case "f":
         this.soundfx1_mc.playSound(1);
         break;
      case "g":
         this.soundfx3_mc.playSound(1);
         break;
      case "h":
         this.soundfx3_mc.playSound(1);
         break;
      case "i":
         this.soundfx3_mc.playSound(1);
         break;
      case "j":
         this.soundfx1_mc.playSound(1);
         break;
      case "k":
         this.soundfx2_mc.playSound(1);
         break;
      case "l":
         this.soundfx2_mc.playSound(1);
         break;
   }
}
_btn.useHandCursor = false;
this.aniInt = 0;
for(var i = 1; i <= 3; i++)
{
   var soundfx_mc = this.attachMovie("soundfx_mc", "soundfx" + i + "_mc", this.getNextHighestDepth());
   soundfx_mc.init("musical_tree_" + i);
   this._parent._parent.addSFXSound(this.soundfx_mc);
}
