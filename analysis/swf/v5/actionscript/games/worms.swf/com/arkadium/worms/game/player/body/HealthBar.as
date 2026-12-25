package com.arkadium.worms.game.player.body
{
   import external.caurina.transitions.Tweener;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol219")]
   public class HealthBar extends Sprite
   {
      
      private var _nCurHealth:Number;
      
      private var _nRenderTime:Number = 2;
      
      private var _nHealthWidth:Number;
      
      private var _sRenderTransition:String = "linear";
      
      public var _cSlider:Sprite;
      
      private var _nMinHealth:Number = 0;
      
      private var _nMaxHealth:Number = 100;
      
      private var _nOldHealth:Number = _nMaxHealth;
      
      public function HealthBar()
      {
         _nCurHealth = _nMaxHealth;
         super();
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,init);
         }
      }
      
      public function set maxHealth(param1:Number) : void
      {
         _nMaxHealth = param1;
         normalize();
      }
      
      public function get minHealth() : Number
      {
         return _nMinHealth;
      }
      
      protected function init(param1:Event = null) : void
      {
         _nHealthWidth = width;
         var _loc2_:GlowFilter = new GlowFilter(16777215,1,5,5,10);
         filters = [_loc2_];
      }
      
      protected function normalize() : void
      {
         _nMaxHealth = Math.max(_nMinHealth,_nMaxHealth);
         _nMinHealth = Math.min(_nMinHealth,_nMaxHealth);
         _nCurHealth = Math.min(_nMaxHealth,Math.max(_nMinHealth,_nCurHealth));
      }
      
      public function set minHealth(param1:Number) : void
      {
         _nMinHealth = param1;
         normalize();
      }
      
      public function get maxHealth() : Number
      {
         return _nMaxHealth;
      }
      
      public function get health() : Number
      {
         return _nCurHealth;
      }
      
      public function set health(param1:Number) : void
      {
         if(_nCurHealth == param1)
         {
            return;
         }
         _nOldHealth = _nCurHealth;
         _nCurHealth = param1;
         normalize();
         var _loc2_:Number = _nHealthWidth * _nCurHealth / _nMaxHealth;
         var _loc3_:Number = _nMaxHealth != _nMinHealth ? _nRenderTime * (Math.abs(_nOldHealth - _nCurHealth) / (_nMaxHealth - _nMinHealth)) : 0;
         Tweener.removeTweens(_cSlider);
         Tweener.addTween(_cSlider,{
            "x":_loc2_ - _nHealthWidth,
            "time":_loc3_,
            "transition":_sRenderTransition
         });
      }
   }
}

