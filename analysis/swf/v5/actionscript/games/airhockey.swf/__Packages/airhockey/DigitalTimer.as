class airhockey.DigitalTimer extends MovieClip
{
   var _bCountingDown;
   var _nElapsedSeconds;
   var _nPauseElapsedTime;
   var _nPauseStartTime;
   var _nStartTime;
   var _nTotalSeconds;
   var _smcMinute;
   var _smcSecondOnes;
   var _smcSecondTenths;
   var _stxTime;
   var onEnterFrame;
   function DigitalTimer()
   {
      super();
      this.stop();
      this._nTotalSeconds = 0;
      this._nElapsedSeconds = 0;
      this._nPauseElapsedTime = 0;
   }
   function startTime(nTotalSeconds, bCountingDown)
   {
      if(nTotalSeconds > 0)
      {
         this.gotoAndStop(1);
         this._nTotalSeconds = nTotalSeconds;
         this._bCountingDown = bCountingDown;
         this.setTimeText(!bCountingDown ? 0 : nTotalSeconds);
         this._nElapsedSeconds = 0;
         this._nStartTime = getTimer();
         this.onEnterFrame = this.updateTime;
      }
   }
   function setTimeText(nSecondsLeft)
   {
      var _loc2_ = Math.floor(nSecondsLeft / 60);
      var _loc5_ = _loc2_ >= 10 ? _loc2_.toString() : "0" + _loc2_;
      var _loc3_ = Math.floor(nSecondsLeft % 60);
      var _loc4_ = _loc3_ >= 10 ? _loc3_.toString() : "0" + _loc3_;
      this._smcMinute.gotoAndStop(_loc2_ + 1);
      this._smcSecondTenths.gotoAndStop(Number(_loc4_.charAt(0)) + 1);
      this._smcSecondOnes.gotoAndStop(Number(_loc4_.charAt(1)) + 1);
      this._stxTime.text = _loc5_ + ":" + _loc4_;
   }
   function getSecondsLeft()
   {
      return !this._bCountingDown ? this._nElapsedSeconds : this._nTotalSeconds - this._nElapsedSeconds;
   }
   function getTimeString()
   {
      var _loc3_ = this.getSecondsLeft();
      var _loc4_ = Math.floor(_loc3_ / 60);
      var _loc2_ = Math.floor(_loc3_ % 60);
      var _loc5_ = _loc2_ >= 10 ? _loc2_.toString() : "0" + _loc2_;
      return _loc4_.toString() + ":" + _loc5_;
   }
   function updateTime()
   {
      if(getTimer() - this._nStartTime >= 1000)
      {
         this._nStartTime = getTimer();
         this._nElapsedSeconds++;
         _root.timer = this._nElapsedSeconds;
         this.setTimeText(!this._bCountingDown ? this._nElapsedSeconds : this._nTotalSeconds - this._nElapsedSeconds);
      }
      if(this._nElapsedSeconds == this._nTotalSeconds)
      {
         airhockey.EventBroadcaster.getInstance().broadcastMessage("TIMES_UP");
         trace("STOP");
         this.stopTime();
      }
   }
   function stopTime()
   {
      delete this.onEnterFrame;
   }
   function pauseTime()
   {
      if(this.isTimeLeft())
      {
         delete this.onEnterFrame;
         this._nPauseStartTime = getTimer();
         if(this._nPauseElapsedTime >= 1000)
         {
            this._nPauseElapsedTime = 0;
            this.updateTime();
         }
      }
   }
   function unpauseTime()
   {
      if(this.isTimeLeft())
      {
         this._nPauseElapsedTime += getTimer() - this._nPauseStartTime;
         this.onEnterFrame = this.updateTime;
      }
   }
   function isTimeLeft()
   {
      return this._nElapsedSeconds >= this._nTotalSeconds ? false : true;
   }
   function isLate()
   {
      return this._nTotalSeconds - this._nElapsedSeconds > 15 ? false : true;
   }
   function isEarly()
   {
      return this._nTotalSeconds - this._nElapsedSeconds < this._nTotalSeconds - 15 ? false : true;
   }
   function gotoSuddenDeath()
   {
      this.gotoAndStop("Overtime");
   }
}
