stop();
var timerBegin = getTimer();
var secondsPerFrame = _root.MyApp._oConnector._nTimer / 100;
this.onEnterFrame = function()
{
   var _loc3_ = getTimer() - timerBegin;
   var _loc2_ = Math.round(_loc3_ / secondsPerFrame) + 14;
   if(this._currentframe != _loc2_)
   {
      this.gotoAndStop(_loc2_);
   }
};
