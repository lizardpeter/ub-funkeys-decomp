function clickOnKey(__key) /*: 7 2 */
{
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
         this.soundfx2_mc.playSound(1);
         break;
      case "c":
         this.soundfx3_mc.playSound(1);
         break;
      case "d":
         this.soundfx4_mc.playSound(1);
         break;
      case "e":
         this.soundfx5_mc.playSound(1);
         break;
      case "f":
         this.soundfx6_mc.playSound(1);
         break;
      case "g":
         this.soundfx7_mc.playSound(1);
         break;
      case "aflat":
         this.soundfx8_mc.playSound(1);
         break;
      case "bflat":
         this.soundfx9_mc.playSound(1);
         break;
      case "csharp":
         this.soundfx10_mc.playSound(1);
         break;
      case "eflat":
         this.soundfx11_mc.playSound(1);
         break;
      case "fsharp":
         this.soundfx12_mc.playSound(1);
         break;
   }
   var _loc3_ = {x: 300, y: 265};
   this.localToGlobal(_loc3_);
   this._parent._parent.clickOnObject(this._parent, _loc3_);
   if(this.organ_mc.glow_mc._currentframe == 1)
   {
      this.organ_mc.glow_mc.gotoAndPlay(2);
   }
   if(this.organ_mc.lights_mc._currentframe == 1)
   {
      this.organ_mc.lights_mc.gotoAndPlay(2);
   }
   if(this.organ_mc.tubes_mc._currentframe == 1)
   {
      this.organ_mc.tubes_mc.gotoAndPlay(2);
   }
   var _loc4_ = Math.floor(Math.random() * 6) + 1;
   if(this.organ_mc["bubbles" + _loc4_ + "_mc"]._currentframe == 1)
   {
      this.organ_mc["bubbles" + _loc4_ + "_mc"].gotoAndPlay(1);
   }
   this.organ_mc.isPlaying = true;
   this.playInt = setInterval(this, "stopPlay", 2000);
}
function stopPlay(Void)
{
   clearInterval(playInt);
   this.organ_mc.isPlaying = false;
}
_btn.useHandCursor = false;
this.aniInt = 0;
for(var i = 1; i <= 12; i++)
{
   var soundfx_mc = this.attachMovie("soundfx_mc", "soundfx" + i + "_mc", this.getNextHighestDepth());
   soundfx_mc.init("organ" + i);
}
