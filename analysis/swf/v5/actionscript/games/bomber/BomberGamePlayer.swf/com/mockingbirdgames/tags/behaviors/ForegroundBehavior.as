package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class ForegroundBehavior extends Behavior
   {
      
      public function ForegroundBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.depth = Number.MAX_VALUE;
         param1.physicsObject.solid = false;
      }
      
      override public function dispose() : void
      {
         instanceView.depth = 0;
         instanceView.physicsObject.solid = true;
      }
   }
}

