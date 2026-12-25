stop();
_btn.useHandCursor = false;
if(this.soundfx_mc == null)
{
   var sound_sfx = this.attachMovie("soundfx_mc","soundfx0_mc",this.getNextHighestDepth());
   this.sound_sfx.init("bouncing_ball");
   this._parent._parent.addSFXSound(this.sound_sfx);
   var i = 1;
   while(i <= 3)
   {
      var soundfx_mc = this.attachMovie("soundfx_mc","soundfx" + i + "_mc",this.getNextHighestDepth());
      soundfx_mc.init("musical_tree_" + i);
      this._parent._parent.addSFXSound(this.soundfx_mc);
      i++;
   }
   var soundfx_mc = this.attachMovie("soundfx_mc","soundfx4_mc",this.getNextHighestDepth());
   soundfx_mc.init("mystbtn");
   this._parent._parent.addSFXSound(this.soundfx_mc);
   var soundfx_mc = this.attachMovie("soundfx_mc","soundfx5_mc",this.getNextHighestDepth());
   soundfx_mc.init("mystbtn2");
   this._parent._parent.addSFXSound(this.soundfx_mc);
}
