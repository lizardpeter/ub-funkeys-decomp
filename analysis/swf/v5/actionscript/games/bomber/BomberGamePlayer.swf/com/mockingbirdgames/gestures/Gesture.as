package com.mockingbirdgames.gestures
{
   public class Gesture
   {
      
      public var down:Boolean = false;
      
      public var left:Boolean = false;
      
      public var secondaryAction:Boolean = false;
      
      public var up:Boolean = false;
      
      public var right:Boolean = false;
      
      public var primaryAction:Boolean = false;
      
      public function Gesture()
      {
         super();
      }
      
      public function get hasInfo() : Boolean
      {
         return left || right || up || down || primaryAction || secondaryAction;
      }
      
      public function toString() : String
      {
         var _loc1_:Array = [];
         if(left)
         {
            _loc1_.push("left");
         }
         if(right)
         {
            _loc1_.push("right");
         }
         if(up)
         {
            _loc1_.push("up");
         }
         if(down)
         {
            _loc1_.push("down");
         }
         if(primaryAction)
         {
            _loc1_.push("primaryAction");
         }
         if(secondaryAction)
         {
            _loc1_.push("secondaryAction");
         }
         return "Gesture: " + _loc1_.join(", ");
      }
   }
}

