package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.BehaviorInstance;
   import com.mockingbirdgames.document.BehaviorResource;
   import com.mockingbirdgames.document.TweakableProperty;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.tags.behaviors.Behavior;
   import com.mockingbirdgames.tags.behaviors.BehaviorFactory;
   import mx.events.PropertyChangeEvent;
   
   public class BehaviorView
   {
      
      private var sceneManager:SceneManager;
      
      private var instanceView:InstanceView;
      
      private var _behaviorInstance:BehaviorInstance;
      
      private var _behaviorResource:BehaviorResource;
      
      private var _behavior:Behavior;
      
      private var _id:String;
      
      public function BehaviorView(param1:InstanceView, param2:SceneManager)
      {
         super();
         this.instanceView = param1;
         this.sceneManager = param2;
      }
      
      public function get behaviorResource() : BehaviorResource
      {
         return _behaviorResource;
      }
      
      public function get behaviorInstance() : BehaviorInstance
      {
         return _behaviorInstance;
      }
      
      public function set behaviorInstance(param1:BehaviorInstance) : void
      {
         if(_behaviorInstance != param1)
         {
            if(_behaviorInstance)
            {
               _behaviorInstance.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange);
               _behaviorInstance.propertyValues.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handlePropertyValuesPropertyChange);
            }
            _behaviorInstance = param1;
            if(_behaviorInstance)
            {
               _behaviorInstance.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleInstancePropertyChange);
               _behaviorInstance.propertyValues.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handlePropertyValuesPropertyChange);
            }
            refreshViewFromInstance();
         }
      }
      
      public function set behaviorResource(param1:BehaviorResource) : void
      {
         if(_behaviorResource != param1)
         {
            if(_behaviorResource)
            {
               _behaviorResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
            }
            _behaviorResource = param1;
            if(_behaviorResource)
            {
               _behaviorResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
            }
            createBehavior();
         }
      }
      
      public function get behavior() : Behavior
      {
         return _behavior;
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         createBehavior();
      }
      
      private function refreshViewFromInstance() : void
      {
         var _loc1_:String = null;
         if(behaviorInstance)
         {
            behaviorResource = sceneManager.modelLocator.resourceLibrary.getBehaviorResourceById(behaviorInstance.resourceId);
            if(behavior)
            {
               for(_loc1_ in behaviorInstance.propertyValues)
               {
                  behavior.setPropertyValue(_loc1_,behaviorInstance.propertyValues[_loc1_]);
               }
            }
         }
      }
      
      public function set behavior(param1:Behavior) : void
      {
         if(_behavior != param1)
         {
            if(_behavior)
            {
               _behavior.dispose();
            }
            _behavior = param1;
         }
      }
      
      private function handleInstancePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "resourceId")
         {
            behaviorResource = sceneManager.modelLocator.resourceLibrary.getBehaviorResourceById(behaviorInstance.resourceId);
         }
      }
      
      public function get id() : String
      {
         return _id;
      }
      
      private function handlePropertyValuesPropertyChange(param1:PropertyChangeEvent) : void
      {
         if(behavior)
         {
            behavior.setPropertyValue(String(param1.property),String(param1.newValue));
         }
      }
      
      private function createBehavior() : void
      {
         var _loc1_:TweakableProperty = null;
         if(behaviorResource)
         {
            behavior = BehaviorFactory.instance.createBehavior(behaviorResource.sourceCode,instanceView,sceneManager);
            if(behavior)
            {
               for each(_loc1_ in behaviorResource.properties)
               {
                  behavior.setPropertyValue(_loc1_.name,_loc1_.defaultValue);
               }
            }
         }
         else
         {
            behavior = null;
         }
      }
      
      public function set id(param1:String) : void
      {
         _id = param1;
      }
      
      public function dispose() : void
      {
         behaviorInstance = null;
         behaviorResource = null;
         behavior = null;
      }
   }
}

