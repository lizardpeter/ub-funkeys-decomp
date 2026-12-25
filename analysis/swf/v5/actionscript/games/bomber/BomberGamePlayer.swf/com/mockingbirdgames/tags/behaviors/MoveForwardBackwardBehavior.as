package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class MoveForwardBackwardBehavior extends GestureBehavior
   {
      
      private var gestureCount:int = 0;
      
      public function MoveForwardBackwardBehavior(param1:InstanceView, param2:SceneManager)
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
         var _loc4_:Point = Point.polar(_loc2_,(instanceView.rotation + instanceView.facingDirection) / 180 * Math.PI);
         if(param1.up)
         {
            instanceView.physicsObject.addForce(_loc4_.x,_loc4_.y);
         }
         if(param1.down)
         {
            instanceView.physicsObject.addForce(-_loc4_.x,-_loc4_.y);
         }
         _loc4_ = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         if(_loc4_.length > _loc3_)
         {
            _loc4_.normalize(_loc3_);
            instanceView.physicsObject.velocityX = _loc4_.x;
            instanceView.physicsObject.velocityY = _loc4_.y;
         }
         var _loc6_:int = int(gestureCount + 1);
         gestureCount = _loc6_;
         if(gestureCount == 1)
         {
            _loc6_ = int(gestureCount + 1);
            gestureCount = _loc6_;
            playSound("sound");
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc2_:Number = Number(propertyValues.maxSpeed);
         var _loc3_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         setSoundVolume(_loc3_.length / _loc2_);
         if(gestureCount > 0)
         {
            var _loc5_:int = int(gestureCount - 1);
            gestureCount = _loc5_;
         }
      }
      
      override public function dispose() : void
      {
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
   }
}

