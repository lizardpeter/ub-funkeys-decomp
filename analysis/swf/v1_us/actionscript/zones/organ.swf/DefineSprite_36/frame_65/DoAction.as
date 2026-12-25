if(this._parent.isPlaying == true)
{
   gotoAndStop("play");
   play();
}
else
{
   this._parent.glow_mc.gotoAndStop(1);
}
