package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class MoveUpDownBehavior extends GestureBehavior
   {
      
      public function MoveUpDownBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handleGesture(param1:Gesture) : void
      {
         if(!param1.up && !param1.down)
         {
            return;
         }
         var _loc2_:Number = Number(propertyValues.acceleration);
         var _loc3_:Number = Number(propertyValues.maxSpeed);
         _loc2_ *= _loc3_;
         if(param1.up)
         {
            instanceView.physicsObject.addForce(0,-_loc2_);
            if(instanceView.physicsObject.velocityY < -_loc3_)
            {
               instanceView.physicsObject.velocityY = -_loc3_;
            }
            instanceView.spriteView.scaleY = Math.abs(instanceView.spriteView.scaleY);
         }
         if(param1.down)
         {
            instanceView.physicsObject.addForce(0,_loc2_);
            if(instanceView.physicsObject.velocityY > _loc3_)
            {
               instanceView.physicsObject.velocityY = _loc3_;
            }
            if(propertyValues.flip.toString().toLowerCase() == "true")
            {
               instanceView.spriteView.scaleY = -1 * Math.abs(instanceView.spriteView.scaleY);
            }
         }
         playSound("sound");
         playAnimation("animation",true);
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc2_:Number = Number(propertyValues.maxSpeed);
         throttleAnimation("animation",Math.abs(instanceView.physicsObject.velocityY) / _loc2_);
         var _loc3_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         setSoundVolume(_loc3_.length / _loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
         instanceView.spriteView.scaleY = Math.abs(instanceView.spriteView.scaleY);
      }
   }
}

