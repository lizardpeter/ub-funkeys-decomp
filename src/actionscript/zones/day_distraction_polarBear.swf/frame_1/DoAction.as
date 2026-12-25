function startDistraction(__url, __path, __level, __dirt5_url)
{
   this._btn.enabled = false;
   this.mc_anim.gotoAndPlay(2);
}
stop();
_btn.enabled = true;
var sound_sfx = this.attachMovie("soundfx_mc", "sound_sfx", this.getNextHighestDepth());
this.sound_sfx.init("polar_bear");
this._parent._parent.addSFXSound(this.sound_sfx);
