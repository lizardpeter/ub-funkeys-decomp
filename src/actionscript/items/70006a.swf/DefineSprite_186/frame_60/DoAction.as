if(this._parent.nRepeat != null && this._parent.nRepeat > 0)
{
   this._parent.nRepeat--;
   gotoAndPlay("idle2");
}
else
{
   gotoAndStop(1);
}
