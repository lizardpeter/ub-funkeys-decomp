package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.CollisionEvent;
   import com.mockingbirdgames.physics.IPhysicsObject;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class ElevatorBehavior extends LogicBehavior
   {
      
      private var varyTicksRemaining:int = 0;
      
      private var noReverseTicks:int = 0;
      
      private var varyAmount:Number = 0;
      
      public function ElevatorBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.fixed = true;
         param1.addEventListener(CollisionEvent.COLLISION,handleCollision,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc9_:int = int(noReverseTicks - 1);
         noReverseTicks = _loc9_;
         var _loc2_:String = String(propertyValues.direction).toLowerCase();
         var _loc3_:Number = Number(propertyValues.speed);
         var _loc4_:Point = new Point(instanceView.physicsObject.velocityX,instanceView.physicsObject.velocityY);
         var _loc5_:Number = Number(propertyValues.variation);
         if(varyTicksRemaining == 0)
         {
            varyAmount = _loc3_ * (Math.random() * 2 - 1) * _loc5_;
            varyTicksRemaining = Math.random() * 90 + 10;
         }
         _loc3_ += varyAmount;
         _loc9_ = int(varyTicksRemaining - 1);
         varyTicksRemaining = _loc9_;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         if(_loc2_ == "down")
         {
            _loc4_.y = _loc3_;
            if(instanceView.y >= sceneManager.sceneView.height - _loc7_)
            {
               instanceView.y = _loc7_;
            }
         }
         else if(_loc2_ == "up")
         {
            _loc4_.y = -_loc3_;
            if(instanceView.y <= _loc7_)
            {
               instanceView.y = sceneManager.sceneView.height - _loc7_;
            }
         }
         else if(_loc2_ == "left")
         {
            _loc4_.x = -_loc3_;
            if(instanceView.x <= _loc6_)
            {
               instanceView.x = sceneManager.sceneView.width - _loc6_;
            }
         }
         else if(_loc2_ == "right")
         {
            _loc4_.x = _loc3_;
            if(instanceView.x >= sceneManager.sceneView.width - _loc6_)
            {
               instanceView.x = _loc6_;
            }
         }
         instanceView.physicsObject.x += _loc4_.x;
         instanceView.physicsObject.y += _loc4_.y;
      }
      
      private function handleCollision(param1:CollisionEvent) : void
      {
         var _loc3_:IPhysicsObject = null;
         var _loc4_:IPhysicsObject = null;
         var _loc5_:InstanceView = null;
         var _loc6_:String = null;
         if(noReverseTicks > 0)
         {
            return;
         }
         var _loc2_:String = propertyValues.reverseObject;
         if(!_loc2_)
         {
            return;
         }
         if(param1.objectA == instanceView.physicsObject)
         {
            _loc3_ = param1.objectA;
            _loc4_ = param1.objectB;
         }
         else
         {
            if(param1.objectB != instanceView.physicsObject)
            {
               return;
            }
            _loc3_ = param1.objectB;
            _loc4_ = param1.objectA;
         }
         if(_loc4_)
         {
            _loc5_ = sceneManager.instanceViews[_loc4_.id] as InstanceView;
            if((Boolean(_loc5_)) && Boolean(_loc5_.objectResource) && _loc5_.objectResource.id == _loc2_)
            {
               _loc6_ = String(propertyValues.direction).toLowerCase();
               if(_loc6_ == "left")
               {
                  _loc6_ = "right";
               }
               else if(_loc6_ == "right")
               {
                  _loc6_ = "left";
               }
               else if(_loc6_ == "up")
               {
                  _loc6_ = "down";
               }
               else if(_loc6_ == "down")
               {
                  _loc6_ = "up";
               }
               propertyValues.direction = _loc6_;
               noReverseTicks = 4;
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.physicsObject.fixed = false;
         instanceView.removeEventListener(CollisionEvent.COLLISION,handleCollision);
      }
   }
}

