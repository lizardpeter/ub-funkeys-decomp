package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class RollingBehavior extends GestureBehavior
   {
      
      public function RollingBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
         param1.physicsObject.collisionShape = CollisionShape.createCircle(param1.physicsObject.collisionShape.coords[0],param1.physicsObject.collisionShape.coords[1],param1.physicsObject.collisionShape.coords[3] / 2);
         param1.physicsObject.lockRotation = false;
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
         }
         if(param1.right)
         {
            instanceView.physicsObject.addForce(_loc2_,0);
            if(instanceView.physicsObject.velocityX > _loc3_)
            {
               instanceView.physicsObject.velocityX = _loc3_;
            }
         }
         playSound("sound");
         playAnimation("animation");
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc2_:Number = Number(propertyValues.maxSpeed);
         var _loc3_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         var _loc4_:Number = _loc3_.length / _loc2_;
         throttleAnimation("animation",_loc4_);
         setSoundVolume(_loc4_);
         var _loc5_:Number = Math.sqrt(instanceView.spriteView.width * instanceView.spriteView.height);
         var _loc6_:Number = 2 * Math.PI * _loc5_;
         var _loc7_:Number = _loc3_.x / _loc6_ * 360 / 20;
         instanceView.rotation += _loc7_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
   }
}

