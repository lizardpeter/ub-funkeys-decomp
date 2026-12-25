package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol105")]
   public dynamic class blackHole extends MovieClip
   {
      
      public var _cBodyBullet:MovieClip;
      
      public function blackHole()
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

