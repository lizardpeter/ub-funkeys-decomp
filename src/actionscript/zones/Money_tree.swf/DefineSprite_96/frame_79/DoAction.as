if(this.nLoseCoins < 0)
{
   this._parent._parent._parent.changeMoney(this.nLoseCoins, "coins");
   var hint5 = _root.MsgMng.getMsgById("moneytree5");
   if(hint5 != null && hint5 != "")
   {
      _root.toolBar_mc.showMessage(hint5);
   }
}
