class PCTimer extends MovieClip
{
   var countdownSnd;
   var idTimerInterval;
   var mcBlinkTimer;
   var nTimerTimeOut;
   var rDC;
   var timer;
   function PCTimer()
   {
      super();
      this.rDC = this._parent;
      this.init();
   }
   function init(Void)
   {
      this.timer = 0;
      this.nTimerTimeOut = 990;
      this.idTimerInterval = 0;
      this.countdownSnd = new Sound(this);
      this.countdownSnd.attachSound("countdownSnd");
   }
   function runTime(Void)
   {
      var _loc4_ = Math.floor(this.timer / 60);
      var _loc5_ = Math.floor(this.timer % 60);
      this.mcBlinkTimer.clock.text = _loc4_.toString();
      this.mcBlinkTimer.clock.text += ":";
      var _loc3_ = String(_loc5_);
      if(_loc3_.length == 1)
      {
         _loc3_ = "0" + _loc3_;
      }
      this.mcBlinkTimer.clock.text += _loc3_;
      if(this.timer == 0)
      {
         this.stopTimer();
         this.timesUp();
         this.gotoAndStop("normal");
      }
      if(this.timer == 10)
      {
         this.gotoAndPlay("blink");
         if(_root.MyApp._oGameManager._bSound)
         {
            this.countdownSnd.start(0,9);
         }
      }
      this.timer = this.timer - 1;
   }
   function startTimer(_timer)
   {
      this.timer = _timer;
      this.runTime();
      clearInterval(this.idTimerInterval);
      this.idTimerInterval = _global.setInterval(this,"runTime",this.nTimerTimeOut);
   }
   function stopTimer(Void)
   {
      this.countdownSnd.stop("countdownSnd");
      this.gotoAndStop("normal");
      clearInterval(this.idTimerInterval);
   }
   function gettimer(Void)
   {
      return this.timer;
   }
   function clearTimer(Void)
   {
      this.timer = 0;
      this.mcBlinkTimer.clock.text = "00:00";
   }
   function blinkTimer()
   {
   }
   function timesUp()
   {
   }
}
