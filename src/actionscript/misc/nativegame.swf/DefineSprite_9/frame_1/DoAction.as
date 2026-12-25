stop();
var sMsg = "Click when the spear\nis over the yellow to\ndefeat the native\'s attack!";
this.pad_mc._txt.text = sMsg.toUpperCase();
this.msg_fmt = this.pad_mc._txt.getTextFormat();
this.msg_fmt.font = "DefFont_b";
this.msg_fmt.align = "right";
this.pad_mc._txt.setTextFormat(this.msg_fmt);
this.pad_mc._txt.setNewTextFormat(this.msg_fmt);
this.pad_mc._txt.embedFonts = true;
