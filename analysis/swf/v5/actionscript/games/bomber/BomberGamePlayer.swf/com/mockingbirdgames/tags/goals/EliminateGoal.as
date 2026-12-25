package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class EliminateGoal extends Goal
   {
      
      private var numDestroyed:int = 0;
      
      public function EliminateGoal(param1:SceneManager)
      {
         super(param1);
         param1.addEventListener(InstanceEvent.KILLED,handleInstanceKilled,false,0,true);
      }
      
      private function handleInstanceKilled(param1:InstanceEvent) : void
      {
         if(param1.targetInstance.objectResource.id == propertyValues.target)
         {
            var _loc3_:int = int(numDestroyed + 1);
            numDestroyed = _loc3_;
         }
      }
      
      override public function get status() : String
      {
         var _loc2_:InstanceView = null;
         var _loc1_:int = Number(propertyValues.count);
         if(_loc1_ == 0)
         {
            if(numDestroyed >= 0)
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
         if(numDestroyed >= Number(propertyValues.count))
         {
            return GoalStatus.ACCOMPLISHED;
         }
         return GoalStatus.POSSIBLE;
      }
   }
}

