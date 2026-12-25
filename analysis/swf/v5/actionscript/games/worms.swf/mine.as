package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol23")]
   public dynamic class mine extends MovieClip
   {
      
      public function mine()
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

