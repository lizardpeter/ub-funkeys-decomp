class Daikiri.Game.Time
{
   function Time(ms)
   {
      this.elapsedMS = ms;
   }
   function get Milliseconds()
   {
      return this.__get__ElapsedMilSeconds() % 1000;
   }
   function get Seconds()
   {
      return Math.round((this.__get__ElapsedMilSeconds() - this.__get__Milliseconds()) % 60000 / 1000);
   }
   function get Minutes()
   {
      return Math.round((this.__get__ElapsedMilSeconds() - this.__get__Seconds() * 1000 - this.__get__Milliseconds()) / 60000);
   }
   function get MillisecondsStr()
   {
      var _loc2_ = this.__get__Milliseconds();
      if(_loc2_ < 100)
      {
         return "0" + _loc2_;
      }
      else if(_loc2_ < 10)
      {
         return "00" + _loc2_;
      }
      else
      {
         return _loc2_.toString();
      }
   }
   function get SecondsStr()
   {
      var _loc2_ = this.__get__Seconds();
      if(_loc2_ < 10)
      {
         return "0" + _loc2_;
      }
      else
      {
         return _loc2_.toString();
      }
   }
   function get MinutesStr()
   {
      var _loc2_ = this.__get__Minutes();
      if(_loc2_ < 10)
      {
         return "0" + _loc2_;
      }
      else
      {
         return _loc2_.toString();
      }
   }
   function get ElapsedMilSeconds()
   {
      return this.elapsedMS;
   }
   function ToString()
   {
      return this.__get__MinutesStr() + ":" + this.__get__SecondsStr() + ":" + this.__get__MillisecondsStr();
   }
   function Substract(milliseconds)
   {
      this.elapsedMS -= milliseconds;
   }
}
