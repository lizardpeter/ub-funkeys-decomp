class Daikiri.World.Objects.StaticObjects.Semaphore extends Daikiri.World.Objects.StaticObject
{
   var semaphoreInterval;
   var lightsState = 1;
   function Semaphore(x, y, id, scale, depth)
   {
      super(x,y,id,scale,depth);
   }
   function Start()
   {
      this.semaphoreInterval = setInterval(this,"SemaphoreCount",1000);
   }
   function SemaphoreCount()
   {
      this.lightsState = this.lightsState + 1;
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
