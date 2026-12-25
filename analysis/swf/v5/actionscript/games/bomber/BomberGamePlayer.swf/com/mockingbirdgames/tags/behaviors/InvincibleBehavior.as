package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class InvincibleBehavior extends Behavior
   {
      
      public function InvincibleBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.invincible = true;
      }
      
      override public function dispose() : void
      {
         instanceView.invincible = false;
      }
   }
}

