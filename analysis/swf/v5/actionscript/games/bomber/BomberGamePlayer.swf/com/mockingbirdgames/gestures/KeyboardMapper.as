package com.mockingbirdgames.gestures
{
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   
   public class KeyboardMapper
   {
      
      private var keyState:Object = {
         "left":false,
         "right":false,
         "up":false,
         "down":false,
         "primary":false,
         "secondary":false
      };
      
      private var mapping:Object = {
         "left":Keyboard.LEFT,
         "right":Keyboard.RIGHT,
         "up":Keyboard.UP,
         "down":Keyboard.DOWN,
         "primary":Keyboard.SPACE,
         "secondary":83
      };
      
      public function KeyboardMapper()
      {
         super();
      }
      
      public function getGesture() : Gesture
      {
         var _loc1_:Gesture = null;
         _loc1_ = new Gesture();
         _loc1_.up = keyState.up;
         _loc1_.down = keyState.down;
         _loc1_.left = keyState.left;
         _loc1_.right = keyState.right;
         _loc1_.primaryAction = keyState.primary;
         _loc1_.secondaryAction = keyState.secondary;
         return _loc1_;
      }
      
      public function handleKeyboardEvent(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in mapping)
         {
            if(param1.keyCode == mapping[_loc2_])
            {
               keyState[_loc2_] = param1.type == KeyboardEvent.KEY_DOWN;
            }
         }
      }
   }
}

