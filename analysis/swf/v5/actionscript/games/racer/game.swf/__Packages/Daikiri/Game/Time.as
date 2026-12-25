class Daikiri.Game.Time
{
   var elapsedMS;
   function Time(ms)
   {
      this.elapsedMS = ms;
   }
   function get Milliseconds()
   {
      return this.ElapsedMilSeconds % 1000;
   }
   function get Seconds()
   {
      return Math.round((this.ElapsedMilSeconds - this.Milliseconds) % 60000 / 1000);
   }
   function get Minutes()
   {
      return Math.round((this.ElapsedMilSeconds - this.Seconds * 1000 - this.Milliseconds) / 60000);
   }
   function get MillisecondsStr()
   {
      var _loc2_ = this.Milliseconds;
      if(_loc2_ < 100)
      {
         return "0" + _loc2_;
      }
      if(_loc2_ < 10)
      {
         return "00" + _loc2_;
      }
      return _loc2_.toString();
   }
   function get SecondsStr()
   {
      var _loc2_ = this.Seconds;
      if(_loc2_ < 10)
      {
         return "0" + _loc2_;
      }
      return _loc2_.toString();
   }
   function get MinutesStr()
   {
      var _loc2_ = this.Minutes;
      if(_loc2_ < 10)
      {
         return "0" + _loc2_;
      }
      return _loc2_.toString();
   }
   function get ElapsedMilSeconds()
   {
      return this.elapsedMS;
   }
   function ToString()
   {
      return this.MinutesStr + ":" + this.SecondsStr + ":" + this.MillisecondsStr;
   }
   function Substract(milliseconds)
   {
      this.elapsedMS -= milliseconds;
   }
}
