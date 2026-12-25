function initIt()
{
   this.msgPress = zone_mc.message_cl.getMsgById("dis_mb_press");
   this.attachMovie("soundfx_mc", "soundfx_mc", this.getNextHighestDepth());
   this.soundfx_mc.init("mystbtn2");
}
stop();
var zone_mc = this._parent._parent;
_btn.useHandCursor = false;
_btn.addHint(hintMes);
