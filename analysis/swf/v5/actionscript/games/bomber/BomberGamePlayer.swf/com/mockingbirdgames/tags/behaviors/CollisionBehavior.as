package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.CollisionEvent;
   import com.mockingbirdgames.physics.IPhysicsObject;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CollisionBehavior extends Behavior
   {
      
      public function CollisionBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(CollisionEvent.COLLISION,preHandleCollision,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(CollisionEvent.COLLISION,preHandleCollision);
      }
      
      private function preHandleCollision(param1:CollisionEvent) : void
      {
         var _loc2_:IPhysicsObject = null;
         var _loc3_:IPhysicsObject = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:InstanceView = null;
         var _loc7_:InstanceView = null;
         if(param1.objectA == instanceView.physicsObject)
         {
            _loc2_ = param1.objectA;
            _loc3_ = param1.objectB;
            _loc4_ = param1.xCorrection;
            _loc5_ = param1.yCorrection;
         }
         else
         {
            if(param1.objectB != instanceView.physicsObject)
            {
               return;
            }
            _loc2_ = param1.objectB;
            _loc3_ = param1.objectA;
            _loc4_ = -param1.xCorrection;
            _loc5_ = -param1.yCorrection;
         }
         if(Boolean(_loc2_) && Boolean(_loc3_))
         {
            _loc6_ = sceneManager.instanceViews[_loc2_.id] as InstanceView;
            _loc7_ = sceneManager.instanceViews[_loc3_.id] as InstanceView;
            if(Boolean(_loc6_) && Boolean(_loc7_))
            {
               handleCollision(_loc6_,_loc7_,_loc4_,_loc5_);
            }
         }
      }
   }
}

