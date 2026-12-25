back_btn.useHandCursor = false;
var _fmt = this.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.msg_txt.setTextFormat(_fmt);
this.msg_txt.setNewTextFormat(_fmt);
this.msg_txt.embedFonts = true;
delete _fmt;
