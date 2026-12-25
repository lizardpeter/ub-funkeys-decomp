class Race.World.Objects.StaticObjects.Semaphore extends Race.World.Objects.StaticObject
{
   var StaticObjMovieClip;
   var semaphoreInterval;
   var lightsState = 1;
   function Semaphore(x, y, id, scale, depth)
   {
      super(x,y,id,scale,depth);
   }
   function Start()
   {
      this.semaphoreInterval = setInterval(this,"SemaphoreCount",30);
   }
   function SemaphoreCount()
   {
      this.lightsState = this.lightsState + 1;
      if(this.lightsState > 1)
      {
         clearInterval(this.semaphoreInterval);
      }
      this.Render();
   }
   function Render()
   {
      super.Render();
      this.StaticObjMovieClip.semaphoreLights.gotoAndStop(this.lightsState);
   }
   function get Started()
   {
      return this.lightsState > 1;
   }
}
