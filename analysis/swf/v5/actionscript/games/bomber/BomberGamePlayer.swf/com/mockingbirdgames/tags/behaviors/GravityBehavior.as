package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class GravityBehavior extends Behavior
   {
      
      public function GravityBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.gravityX = 0;
         param1.physicsObject.gravityY = Number(propertyValues.gravity);
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         instanceView.physicsObject.gravityX = 0;
         instanceView.physicsObject.gravityY = Number(propertyValues.gravity);
      }
      
      override public function dispose() : void
      {
         instanceView.physicsObject.gravityX = 0;
         instanceView.physicsObject.gravityY = 0;
      }
   }
}

