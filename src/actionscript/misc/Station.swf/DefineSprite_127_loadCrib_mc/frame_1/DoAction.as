stop();
back_btn.useHandCursor = false;
var _fmt = this.label_txt.getTextFormat();
_fmt.font = "DefFont_bi";
this.label_txt.setTextFormat(_fmt);
this.label_txt.setNewTextFormat(_fmt);
this.label_txt.embedFonts = true;
delete _fmt;
if(this.sLabel != undefined)
{
   this.gotoAndStop(this.sLabel);
}
this.label_txt.text = this._parent.message_cl.getMsgById("label_wait");
