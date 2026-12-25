class Daikiri.World.Objects.StaticObjects.Semaphore extends Daikiri.World.Objects.StaticObject
{
   var lightsState = 1;
   function Semaphore(x, y, id, scale, depth) /*: 7 6 5 2 3 4 */
   {
      super(x, y, id, scale, depth);
   }
   function Start()
   {
      this.semaphoreInterval = setInterval(this, "SemaphoreCount", 1000);
   }
   function SemaphoreCount()
   {
      this.lightsState++;
      if(this.lightsState > 4)
      {
         clearInterval(this.semaphoreInterval);
      }
      this.Render();
   }
   function Render()
   {
      super.Render();
   }
   function get Started()
   {
      return this.lightsState > 4;
   }
}
