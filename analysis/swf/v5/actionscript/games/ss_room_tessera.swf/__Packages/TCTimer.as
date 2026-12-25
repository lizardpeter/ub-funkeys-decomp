class TCTimer
{
   var aTime;
   var idTimerInterval;
   var nClockTime;
   var nTimerTimeOut;
   var rApp;
   var timer;
   function TCTimer(__app)
   {
      this.rApp = __app;
      this.init();
   }
   function init(Void)
   {
      this.timer = 0;
      this.nTimerTimeOut = 1000;
      this.nClockTime = 0;
      this.idTimerInterval = 0;
      this.aTime = new Array(9,9.3,10,10.3,11,11.3,12,12.3,13,13.3,14,14.3,15,15.3,16,16.3,17,17.3,18);
   }
   function runDayTime22(Void)
   {
      this.timer = this.timer + 1;
      trace(this.timer);
      var _loc4_ = Math.floor(this.timer / 60);
      var _loc6_ = Math.floor(this.timer % 60);
      this.rApp.rDC.clock.text = _loc4_;
      this.rApp.rDC.clock.text += ":";
      var _loc3_ = String(_loc6_);
      if(_loc3_.length == 1)
      {
         _loc3_ = "0" + _loc3_;
      }
      this.rApp.rDC.clock.text += _loc3_;
      this.nClockTime = Number(_loc4_ + "." + _loc3_);
      var _loc5_ = Math.round(this.timer * 120 / this.rApp.nLevelTime);
      this.rApp.rDC.mcBg.timer.gotoAndStop(_loc5_);
      if(_loc5_ == 120)
      {
         this.stopTimer();
         this.rApp.rDC.mcBg.timer.play();
         this.rApp.bGameOver = true;
         _global.setTimeout(this.rApp,"gameOver",500);
      }
   }
   function runDayTime()
   {
      this.timer = this.timer + 1;
      var _loc4_ = Math.floor((this.rApp.nLevelTime - this.timer) / 60);
      var _loc5_ = Math.floor((this.rApp.nLevelTime - this.timer) % 60);
      if(_loc4_ < 10)
      {
         _root.mcBg.timer.min_txt = "0" + _loc4_;
      }
      else
      {
         _root.mcBg.timer.min_txt = _loc4_;
      }
      if(_loc5_ < 10)
      {
         _root.mcBg.timer.sec_txt = "0" + _loc5_;
      }
      else
      {
         _root.mcBg.timer.sec_txt = _loc5_;
      }
      if(_loc4_ <= 0 && _loc5_ <= 0)
      {
         this.stopTimer();
         this.rApp.rDC.mcBg.timer.play();
         this.rApp.bGameOver = true;
         _global.setTimeout(this.rApp,"gameOver",500);
      }
   }
   function startTimer(_timer)
   {
      this.timer = _timer;
      clearInterval(this.idTimerInterval);
      this.idTimerInterval = _global.setInterval(this,"runDayTime",this.nTimerTimeOut);
   }
   function stopTimer(Void)
   {
      clearInterval(this.idTimerInterval);
   }
   function getNumberTime(nTime)
   {
      var _loc2_ = 0;
      while(_loc2_ < 20)
      {
         if(nTime == this.aTime[_loc2_])
         {
            return _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function gettimer(Void)
   {
      return this.timer;
   }
   function clearTimer(Void)
   {
      this.timer = 0;
      this.rApp.rDC.clock.text = "00:00";
      this.rApp.rDC.mcBg.timer.gotoAndStop(1);
   }
}
