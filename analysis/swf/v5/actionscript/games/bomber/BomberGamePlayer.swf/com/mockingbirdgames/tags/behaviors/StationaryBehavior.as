package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class StationaryBehavior extends Behavior
   {
      
      public function StationaryBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.fixed = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.physicsObject.fixed = false;
      }
   }
}

