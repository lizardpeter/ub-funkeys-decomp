class Race.World.Objects.StaticObjects.Semaphore extends Race.World.Objects.StaticObject
{
   var lightsState = 1;
   function Semaphore(x, y, id, scale, depth) /*: 7 6 5 2 3 4 */
   {
      super(x, y, id, scale, depth);
   }
   function Start()
   {
      this.semaphoreInterval = setInterval(this, "SemaphoreCount", 30);
   }
   function SemaphoreCount()
   {
      this.lightsState++;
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
