class mummy_3d_match.game.TimerClass extends MovieClip
{
   var _bTimerOn;
   var _bWarned;
   var _fTimeRanOut;
   var _nOldTime;
   var _nStartingTime;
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
   function setEndFunction(fTimeRanOut)
   {
      this._fTimeRanOut = fTimeRanOut;
   }
   function stopTimer()
   {
      this._bTimerOn = false;
   }
   function startNewCountDown(nTimer)
   {
      this.clearTimer();
      this._bWarned = false;
      this._nStartingTime = nTimer;
      this.setTime(nTimer);
      this._nOldTime = getTimer() / 1000;
      this._bTimerOn = true;
      this.onEnterFrame = this.countDown;
   }
   function countDown()
   {
      trace("PARENT! : " + this._parent._parent._parent._parent);
      if(this._parent._parent._parent._parent == null)
      {
         this._parent._parent._parent.gotoAndStop(2);
      }
      var _loc3_ = getTimer() / 1000;
      if(this._bTimerOn == true)
      {
         this._nTimer -= _loc3_ - this._nOldTime;
         if(this._bWarned == false && this._nTimer < 10)
         {
            this._bWarned = true;
            mummy_3d_match.game.Main.getInstance()._cSoundManager.timeWarningSoundStart();
         }
         if(this._nTimer <= 0)
         {
            this._nTimer = 0;
            this._bTimerOn = false;
            trace("timeranout" + this._fTimeRanOut);
            this._fTimeRanOut();
         }
      }
      this._nOldTime = _loc3_;
      this.gotoAndStop(399 - Math.floor(399 * (this._nTimer / this._nStartingTime)));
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
