if(this._parent._parent.data.special == "0")
{
   var oldState = this._parent._parent.container_mc._visible;
   this._parent._parent.container_mc._visible = false;
}
else
{
   directions_mc._visible = false;
}
if(this._parent._parent.ani_lables_array[this._parent._parent.sAniLable] == 1)
{
   directions_mc.gotoAndStop(75);
}
else
{
   directions_mc.gotoAndStop(this._parent._parent.ani_lables_array[this._parent._parent.sAniLable]);
}
