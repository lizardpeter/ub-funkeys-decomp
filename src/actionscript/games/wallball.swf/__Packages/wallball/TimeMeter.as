class wallball.TimeMeter extends MovieClip
{
   function TimeMeter()
   {
      super();
      this._nTotalSeconds = 0;
      this._nElapsedSeconds = 0;
      this._bCountingDown = false;
      this._nPauseElapsedTime = 0;
   }
   function startTime(nTotalSeconds, bCountingDown)
   {
      if(nTotalSeconds > 0)
      {
         this._nTotalSeconds = nTotalSeconds;
         this._bCountingDown = bCountingDown;
         this.setTimeText(bCountingDown ? nTotalSeconds : 0);
         this._nElapsedSeconds = 0;
         this._nStartTime = getTimer();
         this.onEnterFrame = this.updateTime;
      }
   }
   function setTimeText(nSecondsLeft)
   {
      var _loc2_ = Math.floor(nSecondsLeft / 60);
      var _loc4_ = _loc2_ < 10 ? "0" + _loc2_ : _loc2_.toString();
      var _loc3_ = Math.floor(nSecondsLeft % 60);
      var _loc5_ = _loc3_ < 10 ? "0" + _loc3_ : _loc3_.toString();
      this._stxTime.text = _loc4_ + ":" + _loc5_;
   }
   function updateTime()
   {
      if(getTimer() - this._nStartTime >= 1000)
      {
         this._nStartTime = getTimer();
         this._nElapsedSeconds++;
         _root.timer = this._nElapsedSeconds;
         this.setTimeText(this._bCountingDown ? this._nTotalSeconds - this._nElapsedSeconds : this._nElapsedSeconds);
      }
      if(this._nElapsedSeconds == this._nTotalSeconds)
      {
         trace("STOP");
         this.stopTime();
         arkadium.EventManager.getInstance().broadcastMessage("TIME_UP");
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
      return this._nElapsedSeconds < this._nTotalSeconds ? true : false;
   }
}
