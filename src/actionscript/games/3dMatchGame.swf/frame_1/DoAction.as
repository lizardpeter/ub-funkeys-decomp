function trackProgress()
{
   var _loc2_ = this.getBytesLoaded() / this.getBytesTotal() * 100;
   this._smcPreLoader._smcLoadBar._xscale = _loc2_;
   if(_loc2_ == 100 && this._framesloaded == this._totalframes)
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
var path_s = this._parent == undefined ? "" : "games/";
