package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.document.FinishLine;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CrossFinishLineGoal extends Goal
   {
      
      private var allCrossedFinishLine:Boolean = false;
      
      public function CrossFinishLineGoal(param1:SceneManager)
      {
         super(param1);
      }
      
      override public function get status() : String
      {
         var _loc4_:InstanceView = null;
         var _loc5_:int = 0;
         if(sceneManager.finishLine == FinishLine.NONE)
         {
            return GoalStatus.NA;
         }
         var _loc1_:Number = sceneManager.finishLineDistance;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in sceneManager.instanceViews)
         {
            if(!(Boolean(_loc4_.objectResource) && _loc4_.objectResource.id == propertyValues.target))
            {
               continue;
            }
            _loc2_++;
            switch(sceneManager.finishLine)
            {
               case FinishLine.LEFT_EDGE:
                  if(_loc4_.x < _loc1_)
                  {
                     _loc3_++;
                  }
                  break;
               case FinishLine.RIGHT_EDGE:
                  if(_loc4_.x > sceneManager.sceneView.width - _loc1_)
                  {
                     _loc3_++;
                  }
                  break;
               case FinishLine.TOP_EDGE:
                  if(_loc4_.y < _loc1_)
                  {
                     _loc3_++;
                  }
                  break;
               case FinishLine.BOTTOM_EDGE:
                  if(_loc4_.y > sceneManager.sceneView.height - _loc1_)
                  {
                     _loc3_++;
                  }
            }
         }
         _loc5_ = Number(propertyValues.count);
         if(_loc5_ == 0)
         {
            if(_loc2_ > 0 && _loc3_ == _loc2_)
            {
               return GoalStatus.ACCOMPLISHED;
            }
            return GoalStatus.POSSIBLE;
         }
         if(_loc3_ >= _loc5_)
         {
            return GoalStatus.ACCOMPLISHED;
         }
         return GoalStatus.POSSIBLE;
      }
   }
}

