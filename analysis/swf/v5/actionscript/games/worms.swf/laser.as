package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol26")]
   public dynamic class laser extends MovieClip
   {
      
      public function laser()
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

