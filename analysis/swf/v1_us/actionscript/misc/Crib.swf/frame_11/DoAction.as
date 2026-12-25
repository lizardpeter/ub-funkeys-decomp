stop();
var msg = _root.MsgMng.getMsgById("welcome_crib");
if(msg != null)
{
   _root.toolBar_mc.showMessage(msg);
}
this.showRoom("mcLivingRoom");
this._parent.ready();
