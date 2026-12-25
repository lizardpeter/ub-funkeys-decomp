class Daikiri.Game.Lap.Laps
{
   function Laps()
   {
      this.laps = new Array();
   }
   function GetTotalElapsedTime()
   {
      var _loc3_ = 0;
      for(var _loc2_ = 0; _loc2_ < this.laps.length; _loc2_++)
      {
         _loc3_ += this.laps[_loc2_].ElapsedMilSeconds;
      }
      return _loc3_;
   }
   function AddLap(timer)
   {
      timer.Tick();
      this.laps.push(new Daikiri.Game.Time(timer.__get__ElapsedTime().__get__ElapsedMilSeconds() - this.GetTotalElapsedTime()));
   }
   function GetBestLapTime()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.laps.length; _loc2_++)
      {
         if(_loc2_ == 0 || this.laps[_loc2_].ElapsedMilSeconds < _loc3_.__get__ElapsedMilSeconds())
         {
            _loc3_ = this.laps[_loc2_];
         }
      }
      return _loc3_;
   }
   function GetActualLapNumber()
   {
      return this.laps.length + 1;
   }
   function GetLastLapTime()
   {
      return this.laps[this.laps.length - 1];
   }
}
