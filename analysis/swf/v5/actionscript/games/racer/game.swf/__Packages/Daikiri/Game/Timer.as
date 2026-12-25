class Daikiri.Game.Timer
{
   var milliSecondsAdd;
   var milliStart;
   var time;
   var NroConsultas = 0;
   function Timer()
   {
      this.NroConsultas = 4;
   }
   function Start()
   {
      this.milliStart = getTimer();
      this.milliSecondsAdd = 0;
   }
   function Tick()
   {
      this.time = new Daikiri.Game.Time(getTimer() - this.milliStart + this.milliSecondsAdd);
   }
   function Pause()
   {
      this.milliSecondsAdd = getTimer() - this.milliStart + this.milliSecondsAdd;
   }
   function Play()
   {
      this.milliStart = getTimer();
   }
   function get ElapsedTime()
   {
      return this.time;
   }
   function get UpdateClock()
   {
      if(this.NroConsultas < 4)
      {
         this.NroConsultas = this.NroConsultas + 1;
      }
      else
      {
         this.NroConsultas = 0;
      }
      return this.NroConsultas == 0;
   }
}
