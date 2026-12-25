package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.filters.GlowFilter;
   
   public class GlowBehavior extends LogicBehavior
   {
      
      private var glowInc:Number = 0.1;
      
      private var glowAmount:Number = 0;
      
      public function GlowBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         glowAmount += glowInc;
         if(glowAmount > 1 || glowAmount < 0)
         {
            glowInc *= -1;
         }
         applyFilter(glowAmount);
      }
      
      private function applyFilter(param1:Number) : void
      {
         instanceView.filters = [new GlowFilter(16776960,param1,16,16)];
      }
   }
}

