package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.CollisionEvent;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.views.InstanceView;
   
   public class JumpBehavior extends GestureBehavior
   {
      
      private const MIN_LAST_JUMP_TICKS:int = 10;
      
      private var canJump:Boolean = false;
      
      private var superJumpTimeElapsed:Number = 0;
      
      private var superJumpActive:Boolean = false;
      
      private const DEFAULT_GRAVITY:Number = 25;
      
      private var lastJumpTicks:int = 0;
      
      public function JumpBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(CollisionEvent.COLLISION,handleCollision,false,BehaviorEventPriority.DEFAULT,true);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override protected function handleGesture(param1:Gesture) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(param1.primaryAction)
         {
            if(canJump && lastJumpTicks > MIN_LAST_JUMP_TICKS)
            {
               _loc2_ = Number(propertyValues.runningJump);
               _loc3_ = Number(propertyValues.superJump);
               _loc4_ = Number(propertyValues.force);
               if(param1.left || param1.right)
               {
                  _loc4_ *= _loc2_;
               }
               if(superJumpActive)
               {
                  _loc4_ *= _loc3_;
               }
               instanceView.physicsObject.addForce(0,-_loc4_);
               if(superJumpActive)
               {
                  playSound("superJumpSound");
               }
               else
               {
                  playSound("sound");
               }
               lastJumpTicks = 0;
            }
         }
         if(param1.down)
         {
            if(!canJump)
            {
               _loc4_ = Number(propertyValues.force);
               instanceView.physicsObject.addForce(0,_loc4_ * 0.5);
            }
         }
      }
      
      private function handleCollision(param1:CollisionEvent) : void
      {
         var _loc3_:InstanceView = null;
         if(param1.objectA == instanceView.physicsObject && param1.yCorrection > 0)
         {
            if(Boolean(param1.objectB) && !param1.objectB.solid)
            {
               canJump = false;
            }
            else
            {
               canJump = true;
            }
         }
         else if(param1.objectB == instanceView.physicsObject && param1.yCorrection < 0)
         {
            if(Boolean(param1.objectA) && !param1.objectA.solid)
            {
               canJump = false;
            }
            else
            {
               canJump = true;
            }
         }
         var _loc2_:String = propertyValues.superJumpObject;
         if(_loc2_)
         {
            if(param1.objectA == instanceView.physicsObject && Boolean(param1.objectB))
            {
               _loc3_ = sceneManager.instanceViews[param1.objectB.id] as InstanceView;
            }
            else if(param1.objectB == instanceView.physicsObject && Boolean(param1.objectA))
            {
               _loc3_ = sceneManager.instanceViews[param1.objectA.id] as InstanceView;
            }
            if(Boolean(_loc3_) && Boolean(_loc3_.objectResource) && _loc3_.objectResource.id == _loc2_)
            {
               superJumpActive = true;
               superJumpTimeElapsed = 0;
            }
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc3_:Number = NaN;
         if(instanceView.physicsObject.gravityY == 0)
         {
            instanceView.physicsObject.gravityY = DEFAULT_GRAVITY;
         }
         canJump = false;
         var _loc2_:Number = Number(propertyValues.tilt);
         if(_loc2_)
         {
            _loc3_ = instanceView.physicsObject.velocityY;
            instanceView.spriteView.rotation = _loc3_ / Number(propertyValues.force) * _loc2_ * instanceView.spriteView.scaleX;
         }
         if(superJumpActive)
         {
            superJumpTimeElapsed += param1.deltaTime;
            if(superJumpTimeElapsed > Number(propertyValues.superJumpDuration))
            {
               superJumpActive = false;
            }
         }
         var _loc5_:int = int(lastJumpTicks + 1);
         lastJumpTicks = _loc5_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(CollisionEvent.COLLISION,handleCollision);
         instanceView.removeEventListener(LogicEvent.PRE_LOGIC,handleLogicTick);
      }
   }
}

