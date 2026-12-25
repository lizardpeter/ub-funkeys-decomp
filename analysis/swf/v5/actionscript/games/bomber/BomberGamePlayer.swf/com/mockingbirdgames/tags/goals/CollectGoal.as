package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CollectGoal extends Goal
   {
      
      private var numCollected:int = 0;
      
      public function CollectGoal(param1:SceneManager)
      {
         super(param1);
         param1.addEventListener(InstanceEvent.COLLECTED,handleInstanceCollected,false,0,true);
      }
      
      override public function get status() : String
      {
         var _loc2_:InstanceView = null;
         var _loc1_:int = Number(propertyValues.count);
         if(_loc1_ == 0)
         {
            if(numCollected >= 0)
            {
               for each(_loc2_ in sceneManager.instanceViews)
               {
                  if(Boolean(_loc2_.objectResource) && _loc2_.objectResource.id == propertyValues.target)
                  {
                     return GoalStatus.POSSIBLE;
                  }
               }
               return GoalStatus.ACCOMPLISHED;
            }
            return GoalStatus.POSSIBLE;
         }
         if(numCollected >= _loc1_)
         {
            return GoalStatus.ACCOMPLISHED;
         }
         return GoalStatus.POSSIBLE;
      }
      
      private function handleInstanceCollected(param1:InstanceEvent) : void
      {
         if(param1.targetInstance.objectResource.id == propertyValues.target)
         {
            var _loc3_:int = int(numCollected + 1);
            numCollected = _loc3_;
         }
      }
   }
}

