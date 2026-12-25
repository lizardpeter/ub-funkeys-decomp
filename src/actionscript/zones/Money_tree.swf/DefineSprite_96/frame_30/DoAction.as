this._parent._parent._parent.changeMoney(1, "coins");
var hint = "";
if(this._parent.nShakes == 1)
{
   hint = _root.MsgMng.getMsgById("moneytree3");
}
else
{
   hint = _root.MsgMng.getMsgById("moneytree4");
}
if(hint != null && hint != "")
{
   _root.toolBar_mc.showMessage(hint);
}
