function trackProgress()
{
   var _loc2_ = this.getBytesLoaded() / this.getBytesTotal() * 100;
   this._smcPreLoader._smcLoadBar._xscale = _loc2_;
   if(_loc2_ == 100)
   {
      trace("PERCENT DONE");
      if(this._framesloaded == this._totalframes)
      {
         trace("gotoMAIN " + this._framesloaded + ":" + this._totalframes);
         this.gotoAndStop("Main");
         delete this.onEnterFrame;
      }
   }
}
stop();
this.onEnterFrame = trackProgress;
