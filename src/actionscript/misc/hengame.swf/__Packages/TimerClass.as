class TimerClass extends MovieClip
{
   var _bTimerOn;
   var _bWarned;
   var _nOldTime;
   var _nStartingTime;
   var _nTickTime;
   var _nTimer;
   var _sdtTimer;
   var onEnterFrame;
   function TimerClass()
   {
      super();
      this.onInitialize();
   }
   function onInitialize()
   {
      this.stop();
      this._bTimerOn = false;
      this._bWarned = false;
   }
   function setTime(nTimer)
   {
      this._nTimer = nTimer;
   }
   function getTime()
   {
      return this._nTimer;
   }
   function startTimer()
   {
      this._nOldTime = getTimer() / 1000;
      this._bTimerOn = true;
   }
   function stopTimer()
   {
      this._bTimerOn = false;
   }
   function startNewCountDown(nTimer)
   {
      this.clearTimer();
      this._nStartingTime = nTimer;
      this._nTickTime = this._nStartingTime;
      this.setTime(nTimer);
      this._nOldTime = getTimer() / 1000;
      this._bTimerOn = true;
      this.onEnterFrame = this.countDown;
   }
   function countDown()
   {
      var _loc3_ = getTimer() / 1000;
      if(this._bTimerOn == true)
      {
         this._nTimer -= _loc3_ - this._nOldTime;
         if(this._nTimer <= 0)
         {
            this._nTimer = 0;
            this._bTimerOn = false;
            this._parent.timeRanOut();
         }
      }
      if(this._nTickTime != Math.floor(this._nTimer))
      {
         this._parent.timerTick();
      }
      this._nTickTime = Math.floor(this._nTimer);
      this._nOldTime = _loc3_;
      this.gotoAndStop(100 - Math.floor(100 * (this._nTimer / this._nStartingTime)));
      var _loc4_ = Math.floor(this._nTimer / 60);
      var _loc2_ = Math.floor(this._nTimer % 60);
      if(_loc2_ > 9)
      {
         this._sdtTimer.text = String(_loc4_) + " : " + String(_loc2_);
      }
      else
      {
         this._sdtTimer.text = String(_loc4_) + " : " + ("0" + String(_loc2_));
      }
   }
   function startNewCountUp(nTimer)
   {
      this.clearTimer();
      this._nStartingTime = nTimer;
      this.setTime(nTimer);
      this._nOldTime = getTimer() / 1000;
      this.onEnterFrame = this.countUp;
      this._bTimerOn = true;
   }
   function countUp()
   {
      var _loc2_ = getTimer() / 1000;
      if(this._bTimerOn == true)
      {
         this._nTimer += _loc2_ - this._nOldTime;
      }
      this._nOldTime = _loc2_;
      this._sdtTimer.text = String(this._nTimer);
   }
   function clearTimer()
   {
      this.onEnterFrame = null;
   }
}
