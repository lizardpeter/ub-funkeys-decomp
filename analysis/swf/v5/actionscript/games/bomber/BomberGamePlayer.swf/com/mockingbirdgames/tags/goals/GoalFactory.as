package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.engine.SceneManager;
   
   public class GoalFactory
   {
      
      private static var _instance:GoalFactory;
      
      private static const TYPE_NATIVE:String = "native";
      
      private var registry:Object = {};
      
      public function GoalFactory()
      {
         super();
         if(_instance)
         {
            throw new Error("GoalFactory is a singleton and has already been constructed.");
         }
         registerGoalClass("ArriveAtGoal",ArriveAtGoal);
         registerGoalClass("CollectGoal",CollectGoal);
         registerGoalClass("EliminateGoal",EliminateGoal);
         registerGoalClass("CrossFinishLineGoal",CrossFinishLineGoal);
      }
      
      public static function get instance() : GoalFactory
      {
         if(!_instance)
         {
            _instance = new GoalFactory();
         }
         return _instance;
      }
      
      public function registerGoalClass(param1:String, param2:Class) : void
      {
         trace("Registering goal class: ",param1,param2);
         registry[param1] = param2;
      }
      
      public function createGoal(param1:XML, param2:SceneManager) : Goal
      {
         var _loc3_:Class = null;
         var _loc4_:Goal = null;
         if(param1.@type == TYPE_NATIVE)
         {
            if(registry[param1])
            {
               _loc3_ = registry[param1];
               return new _loc3_(param2);
            }
            throw new Error("No registered goal with name: " + param1);
         }
         throw new Error("Unable to create a goal with sourceCode: " + param1.toXMLString());
      }
   }
}

