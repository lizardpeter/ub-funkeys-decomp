function initialized()
{
   this._parent.ready();
   setTimeout(this, "gotoAndStop", 1000, "ready");
}
stop();
if(this.xmlData == undefined || this.xmlData.toString().length == 0)
{
   this.onEnterFrame = function()
   {
      if(this.xmlData != undefined && this.xmlData.toString().length > 0)
      {
         this.store_mc.setData(this.xmlData);
         this.store_mc.setAccess(this.xmlAccess);
         delete this.onEnterFrame;
      }
   };
}
else
{
   this.store_mc.setData(this.xmlData, this.xmlAccess);
}
this.container = this.store_mc;
var __yes_label = this.store_mc.root.MsgMng.getMsgById("label_yes");
var __no_label = this.store_mc.root.MsgMng.getMsgById("label_no");
var _fmt = this.popup_mc.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.popup_mc.msg_txt.setTextFormat(_fmt);
this.popup_mc.msg_txt.setNewTextFormat(_fmt);
this.popup_mc.msg_txt.embedFonts = true;
delete _fmt;
