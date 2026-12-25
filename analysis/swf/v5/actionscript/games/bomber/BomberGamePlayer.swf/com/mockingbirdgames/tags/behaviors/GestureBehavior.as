package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.GestureEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   
   public class GestureBehavior extends Behavior
   {
      
      public function GestureBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(GestureEvent.GESTURE,preHandleGesture,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      protected function handleGesture(param1:Gesture) : void
      {
      }
      
      protected function handleRightGesture() : void
      {
      }
      
      protected function handleUpGesture() : void
      {
      }
      
      protected function handleSecondaryActionGesture() : void
      {
      }
      
      protected function handlePrimaryActionGesture() : void
      {
      }
      
      protected function handleLeftGesture() : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(GestureEvent.GESTURE,preHandleGesture);
      }
      
      protected function preHandleGesture(param1:GestureEvent) : void
      {
         if(param1.gesture.up)
         {
            handleUpGesture();
         }
         if(param1.gesture.down)
         {
            handleDownGesture();
         }
         if(param1.gesture.left)
         {
            handleLeftGesture();
         }
         if(param1.gesture.right)
         {
            handleRightGesture();
         }
         if(param1.gesture.primaryAction)
         {
            handlePrimaryActionGesture();
         }
         if(param1.gesture.secondaryAction)
         {
            handleSecondaryActionGesture();
         }
         handleGesture(param1.gesture);
      }
      
      protected function handleDownGesture() : void
      {
      }
   }
}

