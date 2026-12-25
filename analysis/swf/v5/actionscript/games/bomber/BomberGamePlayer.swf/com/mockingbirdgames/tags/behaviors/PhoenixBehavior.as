package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class PhoenixBehavior extends Behavior
   {
      
      public function PhoenixBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         instanceView.phoenixObjectResource = sceneManager.modelLocator.resourceLibrary.getObjectResourceById(propertyValues.object);
      }
      
      override public function dispose() : void
      {
         instanceView.phoenixObjectResource = null;
      }
   }
}

