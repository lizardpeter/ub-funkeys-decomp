function setLabelForMe(__btn, __txt, __state)
{
   switch(__btn)
   {
      case this.popup_mc.bubble_mc.yes_btn:
         __txt.text = this.__yes_label;
         break;
      case this.popup_mc.bubble_mc.no_btn:
         __txt.text = this.__no_label;
         break;
   }
   var _loc2_ = __txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   __txt.setTextFormat(_loc2_);
   __txt.setNewTextFormat(_loc2_);
   __txt.embedFonts = true;
   false;
}
stop();
this._btn.useHandCursor = false;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnDoor(_loc2_);
};
var __yes_label = this.gameroom_mc.message_cl.getMsgById("label_yes");
var __no_label = this.gameroom_mc.message_cl.getMsgById("label_no");
var leaveroom_msg = this.gameroom_mc.message_cl.getMsgById("leave_room", [this.gameroom_mc.message_cl.getMsgById("zn_" + this.gameroom_mc.sZone)]);
this.door_btn.addHint(leaveroom_msg);
var _fmt = this.popup_mc.bubble_mc.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.popup_mc.bubble_mc.msg_txt.setTextFormat(_fmt);
this.popup_mc.bubble_mc.msg_txt.setNewTextFormat(_fmt);
this.popup_mc.bubble_mc.msg_txt.embedFonts = true;
delete _fmt;
this.gameroom_mc.onShowScreen(this);
