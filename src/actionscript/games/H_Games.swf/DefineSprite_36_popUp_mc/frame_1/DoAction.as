function setMessage(__str)
{
   this._parent.setNewTextFormatForField(this.msg_txt);
   this.msg_txt.text = __str.toUpperCase();
   var _loc3_ = this.msg_txt._y;
   var _loc4_ = this.msg_txt._height;
   var _loc2_ = this.msg_txt.textHeight;
   this.msg_txt._y = _loc3_ + (_loc4_ - _loc2_) / 2;
}
function setLabelForMe(__btn, __txt, __state)
{
   this._parent.setNewTextFormatForField(__txt);
   switch(__btn)
   {
      case this.yes_btn:
         _loc2_ = this._parent.getMessageById("label_yes");
         __txt.text = _loc2_ == "" || _loc2_ == null ? "YES" : _loc2_;
         break;
      case this.no_btn:
         _loc2_ = this._parent.getMessageById("label_no");
         __txt.text = _loc2_ == "" || _loc2_ == null ? "NO" : _loc2_;
         break;
      case this.ok_btn:
         _loc2_ = this._parent.getMessageById("label_ok");
         __txt.text = _loc2_ == "" || _loc2_ == null ? "OK" : _loc2_;
         break;
   }
}
stop();
_btn.useHandCursor = false;
var type_str;
var mes_str = this._parent.getMessageById("mg_henchman_question");
this.setMessage(mes_str == "" || mes_str == null ? "10 coins are required to play H-game! Do you agree?" : mes_str);
