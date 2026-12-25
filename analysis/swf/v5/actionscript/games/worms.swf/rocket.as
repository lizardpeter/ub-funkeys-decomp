package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol30")]
   public dynamic class rocket extends MovieClip
   {
      
      public function rocket()
      {
         super();
         addFrameScript(0,frame1,4,frame5);
      }
      
      internal function frame5() : *
      {
         stop();
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

