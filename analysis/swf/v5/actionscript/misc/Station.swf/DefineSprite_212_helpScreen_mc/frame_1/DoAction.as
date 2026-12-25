function setVisBtn(__bln)
{
   ok_btn._visible = __bln;
   next_b._visible = __bln;
   next_btn._visible = __bln;
   l_1._visible = __bln;
   l_2._visible = __bln;
}
function nextMessage()
{
   Selection.setFocus("next_btn");
   this._parent.playClick();
   var _loc2_ = 0;
   for(var _loc3_ in this.helps_arr)
   {
      if(_loc2_ == cnt)
      {
         msg_txt.text = helps_arr[_loc3_].mes;
         msg_txt.scroll = 0;
         _sb._visible = msg_txt.maxscroll > 1;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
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
var _fmt = this.msg_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.msg_txt.setTextFormat(_fmt);
this.msg_txt.setNewTextFormat(_fmt);
this.msg_txt.embedFonts = true;
_fmt = this.l_1.getTextFormat();
_fmt.font = "DefFont_b";
this.l_1.setTextFormat(_fmt);
this.l_1.setNewTextFormat(_fmt);
this.l_1.embedFonts = true;
_fmt = this.l_2.getTextFormat();
_fmt.font = "DefFont_b";
this.l_2.setTextFormat(_fmt);
this.l_2.setNewTextFormat(_fmt);
this.l_2.embedFonts = true;
delete _fmt;
msg_txt.text = this._parent.message_cl.getMsgById("station_hd_welcome");
_sb._visible = msg_txt.maxscroll > 1;
l_1.text = this._parent.message_cl.getMsgById("label_ok");
l_2.text = this._parent.message_cl.getMsgById("label_next");
var helps_arr = this._parent.objDataSet.getHelpsAll();
var cnt = Math.floor(Math.random() * helps_arr.length);
_global.setTimeout(this,"endHello",5000);
this.onMouseDown = function()
{
   if(this.next_btn.hitTest(this._parent._xmouse,this._parent._ymouse,true))
   {
      nextMessage();
   }
};
