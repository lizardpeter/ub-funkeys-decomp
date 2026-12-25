class ScissorsClasses.Timer
{
   var idTimerInterval;
   var nTime;
   var nTimerTimeOut;
   var rApp;
   function Timer(__app)
   {
      this.rApp = __app;
      this.init();
   }
   function init(Void)
   {
      this.nTime = 0;
      this.nTimerTimeOut = 1000;
   }
   function setTimerTimeOut(__t)
   {
      this.nTimerTimeOut = __t;
   }
   function getTimerTimeOut(Void)
   {
      return this.nTimerTimeOut;
   }
   function runDayTime(Void)
   {
      this.nTime = this.nTime + 1;
      if(this.nTime < 0)
      {
         this.nTime = 0;
      }
      var _loc2_ = Math.floor(this.nTime / 60);
      var _loc3_ = Math.floor(this.nTime % 60);
      var _loc4_ = _loc2_ >= 10 ? String(_loc2_) : "0" + String(_loc2_);
      _loc4_ += ":";
      _loc4_ += _loc3_ >= 10 ? String(_loc3_) : "0" + String(_loc3_);
      this.rApp.displayTime(_loc4_);
      if(this.nTime % this.rApp.oLevel.arrEnemyTimeout[this.rApp.oLevel.getLevel()] == 0)
      {
         this.rApp.oEnemyWalker.addEnemies();
      }
   }
   function startTimer(__t)
   {
      if(__t == null)
      {
         return undefined;
      }
      this.nTime = __t;
      this.runDayTime();
      clearInterval(this.idTimerInterval);
      this.idTimerInterval = setInterval(this,"runDayTime",this.nTimerTimeOut);
   }
   function stopTimer(Void)
   {
      clearInterval(this.idTimerInterval);
   }
   function setTimer(__t)
   {
      this.nTime = __t;
      this.runDayTime();
   }
   function getTime(Void)
   {
      return this.nTime;
   }
}
