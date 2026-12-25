if(this._parent.nRepeat != undefined && this._parent.nRepeat > 0)
{
   this._parent.nRepeat--;
   gotoAndStop("foot_tapping");
   play();
}
else
{
   stop();
}
