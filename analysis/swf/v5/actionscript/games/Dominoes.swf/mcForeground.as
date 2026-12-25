package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol40")]
   public dynamic class mcForeground extends MovieClip
   {
      
      public var p1Head:mcHeadAvatar;
      
      public var p2Timer:TextField;
      
      public var p1Timer:TextField;
      
      public var mcMyLives:mcLifes;
      
      public var mcOppLives:mcLifes;
      
      public var p2Score:TextField;
      
      public var p1Score:TextField;
      
      public var p2Head:mcHeadAvatar;
      
      public function mcForeground()
      {
         super();
      }
   }
}

