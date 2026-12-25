function setVisBtn(__bln)
{
   ok_btn._visible = __bln;
   next_btn._visible = __bln;
   l_1._visible = __bln;
   l_2._visible = __bln;
}
function nextMessage()
{
   this._parent.playClick();
   CLogger.trace("HelpDesk::nextMessage:" + cnt);
   mes_txt.text = helps_arr[cnt].mes;
   cnt++;
   if(cnt >= helps_arr.length)
   {
      cnt = 0;
   }
}
function endHello()
{
   nextMessage();
   setVisBtn(true);
}
back_btn.useHandCursor = false;
back1_btn.useHandCursor = false;
setVisBtn(false);
mes_txt.setStyle("color",0);
mes_txt.setStyle("fontSize",14);
mes_txt.setStyle("fontFamily","Kid Kosmic");
mes_txt.setStyle("fontWeight","none");
mes_txt.editable = false;
mes_txt.border_mc._alpha = 0;
mes_txt.boundingBox_mc._alpha = 0;
mes_txt.label.selectable = false;
mes_txt.text = this._parent.message_cl.getMsgById("station_hd_welcome");
var helps_arr = this._parent.objDataSet.getHelpsArr();
var cnt = Math.floor(Math.random() * helps_arr.length);
_global.setTimeout(this,"endHello",5000);
