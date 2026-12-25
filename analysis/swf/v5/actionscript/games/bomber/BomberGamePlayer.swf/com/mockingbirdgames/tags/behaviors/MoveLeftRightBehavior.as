package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class MoveLeftRightBehavior extends GestureBehavior
   {
      
      public function MoveLeftRightBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handleGesture(param1:Gesture) : void
      {
         if(!param1.left && !param1.right)
         {
            return;
         }
         var _loc2_:Number = Number(propertyValues.acceleration);
         var _loc3_:Number = Number(propertyValues.maxSpeed);
         _loc2_ *= _loc3_;
         if(param1.left)
         {
            instanceView.physicsObject.addForce(-_loc2_,0);
            if(instanceView.physicsObject.velocityX < -_loc3_)
            {
               instanceView.physicsObject.velocityX = -_loc3_;
            }
            if(propertyValues.flip.toString().toLowerCase() == "true")
            {
               instanceView.spriteView.scaleX = -1 * Math.abs(instanceView.spriteView.scaleX);
            }
         }
         if(param1.right)
         {
            instanceView.physicsObject.addForce(_loc2_,0);
            if(instanceView.physicsObject.velocityX > _loc3_)
            {
               instanceView.physicsObject.velocityX = _loc3_;
            }
            instanceView.spriteView.scaleX = Math.abs(instanceView.spriteView.scaleX);
         }
         playAnimation("animation",true);
         playSound("sound");
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc2_:Number = Number(propertyValues.maxSpeed);
         throttleAnimation("animation",Math.abs(instanceView.physicsObject.velocityX) / _loc2_);
         var _loc3_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         setSoundVolume(_loc3_.length / _loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
         instanceView.spriteView.scaleX = Math.abs(instanceView.spriteView.scaleX);
      }
   }
}

