package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class BackgroundBehavior extends Behavior
   {
      
      public function BackgroundBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.layerId = "background";
         param1.physicsObject.collidable = false;
      }
      
      override public function dispose() : void
      {
         instanceView.layerId = "foreground";
         instanceView.physicsObject.collidable = true;
      }
   }
}

