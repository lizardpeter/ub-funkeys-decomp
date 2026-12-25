package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol35")]
   public dynamic class bigRocket extends MovieClip
   {
      
      public function bigRocket()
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

