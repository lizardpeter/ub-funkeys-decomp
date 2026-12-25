package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class TumbleBehavior extends Behavior
   {
      
      public function TumbleBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.lockRotation = false;
      }
      
      override public function dispose() : void
      {
         instanceView.physicsObject.lockRotation = true;
      }
   }
}

