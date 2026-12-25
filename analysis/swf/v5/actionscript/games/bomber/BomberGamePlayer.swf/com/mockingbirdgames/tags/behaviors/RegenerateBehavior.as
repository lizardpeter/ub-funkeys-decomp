package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class RegenerateBehavior extends Behavior
   {
      
      public function RegenerateBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         instanceView.regenerateDelay = Number(propertyValues.delay);
         instanceView.regenerates = Number(propertyValues.count);
      }
      
      override public function dispose() : void
      {
         instanceView.regenerates = 0;
      }
   }
}

