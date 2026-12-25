package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class RotateLeftRightBehavior extends GestureBehavior
   {
      
      public function RotateLeftRightBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handleGesture(param1:Gesture) : void
      {
         var _loc2_:Number = Number(propertyValues.speed);
         if(param1.left)
         {
            instanceView.rotation -= _loc2_;
         }
         else if(param1.right)
         {
            instanceView.rotation += _loc2_;
         }
         if(param1.left || param1.right)
         {
            playSound("sound");
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc2_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         setSoundVolume(_loc2_.length / propertyValues.speed);
      }
      
      override public function dispose() : void
      {
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
   }
}

