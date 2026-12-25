package com.mockingbirdgames.controls
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.events.Event;
   import mx.core.UIComponent;
   
   public class Spinner extends UIComponent
   {
      
      public static const ROTATION_INCREMENT:int = 5;
      
      private var tick:Shape;
      
      public function Spinner()
      {
         super();
      }
      
      private function drawTick(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = Math.min(param1,param2) / 4;
         var _loc6_:Number = _loc5_ / 2;
         var _loc7_:Number = _loc5_ / 4;
         var _loc8_:Graphics = tick.graphics;
         _loc8_.clear();
         _loc8_.lineStyle(2,16777215,0.25);
         _loc8_.beginFill(16777215,0.25);
         _loc8_.drawCircle(_loc3_,_loc4_,_loc5_);
         _loc8_.drawCircle(_loc3_ + _loc6_,_loc4_,_loc7_);
         _loc8_.drawCircle(_loc3_ - _loc6_,_loc4_,_loc7_);
         _loc8_.drawCircle(_loc3_,_loc4_ + _loc6_,_loc7_);
         _loc8_.drawCircle(_loc3_,_loc4_ - _loc6_,_loc7_);
         _loc8_.endFill();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         if(param1 != super.visible)
         {
            super.visible = param1;
            if(param1)
            {
               addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
            }
            else
            {
               removeEventListener(Event.ENTER_FRAME,handleEnterFrame);
            }
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         drawTick(param1,param2);
         tick.x = param1 / 2;
         tick.y = param2 / 2;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         tick = new Shape();
         drawTick(unscaledWidth,unscaledHeight);
         tick.x = unscaledWidth / 2;
         tick.y = unscaledHeight / 2;
         addChild(tick);
         if(visible)
         {
            addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
         }
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         tick.rotation += ROTATION_INCREMENT;
      }
   }
}

