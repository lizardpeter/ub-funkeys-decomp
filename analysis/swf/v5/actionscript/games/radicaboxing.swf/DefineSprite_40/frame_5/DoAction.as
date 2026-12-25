myTime--;
trace(_parent.blnPauseOnGameOff);
if(myTime > 0 || _parent.blnPauseOnGameOff)
{
   gotoAndPlay(this._currentframe - 2);
}
