package com.arkadium.worms.game.ui
{
   import com.arkadium.worms.game.utils.GameEngineUtils;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class CPreySelector extends Sprite
   {
      
      private var _iId:int;
      
      public function CPreySelector(param1:int)
      {
         super();
         var _loc2_:MovieClip = new preySelector();
         addChild(_loc2_);
         _iId = param1;
         filters = [GameEngineUtils.getGlowFilter(2)];
      }
      
      public function get id() : int
      {
         return _iId;
      }
   }
}

