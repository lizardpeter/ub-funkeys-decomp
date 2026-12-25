function setNewTextFormatForField(__txt)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
function setLabelForMe(__btn, __txt, __state)
{
   this.setNewTextFormatForField(__txt);
   var _loc2_;
   switch(__btn)
   {
      case this.yes_btn:
         _loc2_ = this._parent.MsgMng.getMsgById("label_yes");
         __txt.text = !(_loc2_ == null || _loc2_ == "") ? _loc2_ : "YES";
         break;
      case this.no_btn:
         _loc2_ = this._parent.MsgMng.getMsgById("label_no");
         __txt.text = !(_loc2_ == null || _loc2_ == "") ? _loc2_ : "NO";
      default:
         return;
   }
}
function refreshBtn()
{
   this.setLabelForMe(this.yes_btn,this.yes_btn.labelUp_mc._txt,"up");
   this.setLabelForMe(this.no_btn,this.no_btn.labelUp_mc._txt,"up");
}
back_btn.useHandCursor = false;
this.setNewTextFormatForField(this.msg_txt);
