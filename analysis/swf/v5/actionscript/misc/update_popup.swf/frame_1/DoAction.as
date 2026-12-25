function setNewTextFormatForField(__txt, __bln)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = __bln != null ? "DefFont_bi" : "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
function getMessage(__type, __txt, __bln)
{
   if(__type == "question" || __type == "download1" || __type == "end")
   {
      __txt.html = true;
      __txt.htmlText = this._parent.getMessage(__type);
   }
   else
   {
      __txt.text = this._parent.getMessage(__type);
   }
   this.setNewTextFormatForField(__txt,__bln);
}
function setLabelForMe(__btn, __txt, __state)
{
   this.setNewTextFormatForField(__txt);
   switch(__btn)
   {
      case this.cancel_btn:
         __txt.text = this._parent.getMessage("label_cancel");
         break;
      case this.yes_btn:
         __txt.text = this._parent.getMessage("label_yes");
         break;
      case this.no_btn:
         __txt.text = this._parent.getMessage("label_no");
         break;
      case this.ok_btn:
         __txt.text = this._parent.getMessage("label_go");
      default:
         return;
   }
}
stop();
this.getMessage("check",this.msg_txt);
