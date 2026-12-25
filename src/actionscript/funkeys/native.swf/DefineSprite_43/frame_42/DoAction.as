if(this._parent.nRepeat != undefined && this._parent.nRepeat > 0)
{
   this._parent.nRepeat--;
   gotoAndStop("head_move");
   play();
}
else
{
   stop();
}
