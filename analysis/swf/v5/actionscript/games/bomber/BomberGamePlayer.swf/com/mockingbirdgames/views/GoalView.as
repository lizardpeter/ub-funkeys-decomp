package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.GoalInstance;
   import com.mockingbirdgames.document.GoalResource;
   import com.mockingbirdgames.document.TweakableProperty;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.tags.goals.Goal;
   import com.mockingbirdgames.tags.goals.GoalFactory;
   import com.mockingbirdgames.tags.goals.GoalStatus;
   import mx.events.PropertyChangeEvent;
   
   public class GoalView
   {
      
      private var _goalInstance:GoalInstance;
      
      private var goal:Goal;
      
      private var _goalResource:GoalResource;
      
      private var sceneManager:SceneManager;
      
      private var _id:String;
      
      public function GoalView(param1:SceneManager)
      {
         super();
         this.sceneManager = param1;
      }
      
      public function get goalResource() : GoalResource
      {
         return _goalResource;
      }
      
      public function set goalResource(param1:GoalResource) : void
      {
         if(_goalResource != param1)
         {
            if(_goalResource)
            {
               _goalResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
            }
            _goalResource = param1;
            if(_goalResource)
            {
               _goalResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
            }
            refreshViewFromResource();
         }
      }
      
      private function handlePropertyValuesPropertyChange(param1:PropertyChangeEvent) : void
      {
         if(goal)
         {
            goal.setPropertyValue(param1.property.toString(),param1.newValue.toString());
         }
      }
      
      public function get goalInstance() : GoalInstance
      {
         return _goalInstance;
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         refreshViewFromResource();
      }
      
      public function set goalInstance(param1:GoalInstance) : void
      {
         if(_goalInstance != param1)
         {
            if(_goalInstance)
            {
               _goalInstance.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange);
               _goalInstance.propertyValues.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handlePropertyValuesPropertyChange);
            }
            _goalInstance = param1;
            if(_goalInstance)
            {
               _goalInstance.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange,false,0,true);
               _goalInstance.propertyValues.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handlePropertyValuesPropertyChange,false,0,true);
            }
            refreshViewFromInstance();
         }
      }
      
      private function handleInstancePropertyChange(param1:PropertyChangeEvent) : void
      {
         refreshViewFromInstance();
      }
      
      public function get status() : String
      {
         if(goal)
         {
            return goal.status;
         }
         return GoalStatus.POSSIBLE;
      }
      
      public function set id(param1:String) : void
      {
         _id = param1;
      }
      
      private function refreshViewFromResource() : void
      {
         var _loc1_:TweakableProperty = null;
         if(goalResource)
         {
            goal = GoalFactory.instance.createGoal(goalResource.sourceCode,sceneManager);
            for each(_loc1_ in goalResource.properties)
            {
               goal.setPropertyValue(_loc1_.name,_loc1_.defaultValue);
            }
         }
         else
         {
            goal = null;
         }
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      private function refreshViewFromInstance() : void
      {
         var _loc1_:String = null;
         if(goalInstance)
         {
            id = goalInstance.id;
            goalResource = sceneManager.modelLocator.resourceLibrary.getGoalResourceById(goalInstance.resourceId);
            if(goal)
            {
               for(_loc1_ in goalInstance.propertyValues)
               {
                  goal.setPropertyValue(_loc1_,goalInstance.propertyValues[_loc1_]);
               }
            }
         }
         else
         {
            goalResource = null;
         }
      }
   }
}

