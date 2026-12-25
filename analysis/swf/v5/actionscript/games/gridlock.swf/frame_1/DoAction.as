function trackProgress()
{
   var _loc2_ = this.getBytesLoaded() / this.getBytesTotal() * 100;
   Trace.info("Preloader ::" + _loc2_);
   this._smcPreLoader._smcLoadBar._xscale = _loc2_;
   if(_loc2_ == 100)
   {
      this.gotoAndStop("Main");
      delete this.onEnterFrame;
   }
}
if(this.getBytesLoaded() == this.getBytesTotal())
{
   this.gotoAndStop("Main");
}
else
{
   stop();
   this.onEnterFrame = trackProgress;
}
_parent.gameStart(true);
_lockroot = true;
var globalSound = new Sound(this);
