package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class SpecialEffectsBehavior extends CollisionBehavior
   {
      
      public function SpecialEffectsBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(InstanceEvent.KILLED,handleInstanceKilled,false,0,true);
      }
      
      private function handleInstanceKilled(param1:InstanceEvent) : void
      {
         playSound("instanceKilledSound");
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         if(param2.playerFocus)
         {
            playSound("playerCollisionSound");
         }
         else
         {
            playSound("propCollisionSound");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(InstanceEvent.KILLED,handleInstanceKilled);
      }
   }
}

