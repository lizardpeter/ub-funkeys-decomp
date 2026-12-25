stop();
_btn.useHandCursor = false;
_btn.addHint(hintMes);
var msgPress = _root.MsgMng.getMsgById("dis_mb_press");
if(this.soundfx_mc == null)
{
   this.attachMovie("soundfx_mc","soundfx_mc",this.getNextHighestDepth());
   this.soundfx_mc.init("mystbtn");
}
