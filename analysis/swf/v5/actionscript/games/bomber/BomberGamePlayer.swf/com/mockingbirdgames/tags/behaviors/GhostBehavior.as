package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class GhostBehavior extends Behavior
   {
      
      public function GhostBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.physicsObject.solid = false;
      }
      
      override public function dispose() : void
      {
         instanceView.physicsObject.solid = true;
      }
   }
}

