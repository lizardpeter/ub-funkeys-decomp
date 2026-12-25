package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.CollisionEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class ArriveAtGoal extends Goal
   {
      
      private var playerArrivedAt:Boolean = false;
      
      public function ArriveAtGoal(param1:SceneManager)
      {
         super(param1);
         param1.physicsManager.addEventListener(CollisionEvent.COLLISION,handleCollision,false,1,true);
      }
      
      private function handleCollision(param1:CollisionEvent) : void
      {
         var _loc2_:InstanceView = null;
         var _loc3_:InstanceView = null;
         if(param1.objectA)
         {
            _loc2_ = InstanceView(sceneManager.instanceViews[param1.objectA.id]);
         }
         if(param1.objectB)
         {
            _loc3_ = InstanceView(sceneManager.instanceViews[param1.objectB.id]);
         }
         if(Boolean(_loc2_ && _loc3_) && Boolean(_loc2_.objectResource) && Boolean(_loc3_.objectResource))
         {
            if(_loc2_.playerFocus && _loc3_.objectResource.id == propertyValues.target || _loc3_.playerFocus && _loc2_.objectResource.id == propertyValues.target)
            {
               playerArrivedAt = true;
            }
         }
      }
      
      override public function get status() : String
      {
         var _loc1_:Boolean = playerArrivedAt;
         playerArrivedAt = false;
         if(_loc1_)
         {
            return GoalStatus.ACCOMPLISHED;
         }
         return GoalStatus.POSSIBLE;
      }
   }
}

