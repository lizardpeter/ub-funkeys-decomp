function setMessage(__msg)
{
   if(__msg != null && __msg != "")
   {
      msg_txt.text = __msg;
   }
}
function setLabelForMe(__btn, __txt, __state)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
   switch(__btn)
   {
      case close_btn:
         __txt.text = "OK";
         break;
   }
}
back_btn.useHandCursor = false;
close_btn.onRelease = function()
{
   CLogger.trace("onRelease::CloseBtn: " + this);
   root.popupMng_mc.closePopup(this._parent);
};
setMessage(root.MsgMng.getMsgById("a1_disconnect"));
var _fmt = msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
msg_txt.setTextFormat(_fmt);
msg_txt.setNewTextFormat(_fmt);
msg_txt.embedFonts = true;
delete _fmt;
