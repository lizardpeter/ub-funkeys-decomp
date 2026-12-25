stop();
back_btn.useHandCursor = false;
if(this.sLabel != undefined)
{
   this.gotoAndStop(this.sLabel);
}
var _fmt = this.label_txt.getTextFormat();
_fmt.font = "DefFont_bi";
this.label_txt.setTextFormat(_fmt);
this.label_txt.setNewTextFormat(_fmt);
this.label_txt.embedFonts = true;
this.label_txt.text = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT")).MsgMng.getMsgById("label_wait");
