if(this._parent == null)
{
   this.stop();
   game_mc._visible = false;
}
var blurp_sfx = this.attachMovie("soundfx_mc", "blurp_sfx", this.getNextHighestDepth());
this.game_mc._txt.text = this._parent.message_cl.getMsgById("creepy_info");
var _fmt = game_mc._txt.getTextFormat();
_fmt.font = "DefFont_b";
game_mc._txt.setTextFormat(_fmt);
game_mc._txt.setNewTextFormat(_fmt);
game_mc._txt.embedFonts = true;
