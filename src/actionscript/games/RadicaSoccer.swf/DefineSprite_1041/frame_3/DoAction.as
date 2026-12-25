function movee()
{
   if(_root.blnGameOn)
   {
      this._parent._x -= this._parent.step;
      this._parent._x -= this._parent.step;
   }
}
clearInterval(interval);
_root.mouseSpinTarget._x = 1000;
if(!_root.blnGameOn)
{
   stop();
}
interval = setInterval(this, "movee", 35);
