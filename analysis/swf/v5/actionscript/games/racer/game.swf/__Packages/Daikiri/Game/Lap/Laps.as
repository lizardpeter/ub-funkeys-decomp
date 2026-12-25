class Daikiri.Game.Lap.Laps
{
   var laps;
   function Laps()
   {
      this.laps = new Array();
   }
   function GetTotalElapsedTime()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.laps.length)
      {
         _loc3_ += this.laps[_loc2_].ElapsedMilSeconds;
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
   function AddLap(timer)
   {
      timer.Tick();
      this.laps.push(new Daikiri.Game.Time(timer.ElapsedTime.ElapsedMilSeconds - this.GetTotalElapsedTime()));
   }
   function GetBestLapTime()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.laps.length)
      {
         if(_loc2_ == 0 || this.laps[_loc2_].ElapsedMilSeconds < _loc3_.ElapsedMilSeconds)
         {
            _loc3_ = this.laps[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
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
