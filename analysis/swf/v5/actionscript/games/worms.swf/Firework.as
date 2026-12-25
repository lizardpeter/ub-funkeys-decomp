package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol98")]
   public dynamic class Firework extends MovieClip
   {
      
      public function Firework()
      {
         super();
         addFrameScript(25,frame26);
      }
      
      internal function frame26() : *
      {
         stop();
      }
   }
}

