function setLabelForMe(__btn, __txt, __state)
{
   this.label_arr[__state] = __txt;
   var _loc2_ = __txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   __txt.setTextFormat(_loc2_);
   __txt.setNewTextFormat(_loc2_);
   __txt.embedFonts = true;
   var _loc4_ = this._parent.MsgMng.getMsgById("label_m_quit");
   __txt.text = _loc4_ == "" ? "QUIT GAME" : _loc4_;
   false;
}
function refreshBtn()
{
   this.setLabelForMe(this.quit_btn, this.label_arr.up, "up");
}
this.back_btn.useHandCursor = false;
var label_arr = new Array();
var _fmt = this.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.msg_txt.setTextFormat(_fmt);
this.msg_txt.setNewTextFormat(_fmt);
this.msg_txt.embedFonts = true;
delete _fmt;
