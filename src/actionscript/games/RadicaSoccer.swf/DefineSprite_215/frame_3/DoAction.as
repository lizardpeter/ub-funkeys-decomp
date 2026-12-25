function movee()
{
   if(_root.blnGameOn)
   {
      this._parent._x -= this._parent.step;
   }
}
if(!_root.blnGameOn)
{
   stop();
}
interval = setInterval(this, "movee", 35);
