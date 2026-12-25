function setVisible(__bln)
{
   this._visible = __bln;
   this._parent._parent.bitty_mc._visible = !__bln;
}
