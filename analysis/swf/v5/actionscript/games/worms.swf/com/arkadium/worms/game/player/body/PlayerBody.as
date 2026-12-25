package com.arkadium.worms.game.player.body
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol214")]
   public class PlayerBody extends MovieClip
   {
      
      public static const STAND:String = "stand";
      
      public static const SHOOT:String = "shoot";
      
      private var _sViewState:String = "stand";
      
      public var _smcSubBody:MovieClip;
      
      public function PlayerBody()
      {
         addFrameScript(0,frame1,29,frame30);
         super();
         _smcSubBody.stop();
      }
      
      internal function frame30() : *
      {
         gotoAndStop("stand");
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      public function set viewState(param1:String) : void
      {
         _sViewState = param1;
         gotoAndPlay(_sViewState);
      }
      
      public function get viewState() : String
      {
         return _sViewState;
      }
   }
}

