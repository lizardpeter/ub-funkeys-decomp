if(this._parent.nRepeat != null && this._parent.nRepeat > 0)
{
   this._parent.nRepeat--;
   gotoAndStop("idle1");
   play();
}
else
{
   gotoAndStop(1);
}
