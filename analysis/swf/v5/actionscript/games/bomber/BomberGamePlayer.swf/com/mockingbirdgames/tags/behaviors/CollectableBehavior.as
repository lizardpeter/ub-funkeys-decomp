package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CollectableBehavior extends CollisionBehavior
   {
      
      private var collected:Boolean = false;
      
      public function CollectableBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         if(param2.playerFocus && !collected && !instanceView.tempInvincible)
         {
            collected = true;
            playSoundComplete("sound");
            applyReward(param2);
            sceneManager.collectInstanceView(param1);
         }
      }
      
      private function applyReward(param1:InstanceView) : void
      {
         if(propertyValues.reward == "Extra Life" && sceneManager.lives > 0)
         {
            ++sceneManager.lives;
         }
         else if(propertyValues.reward == "Invincibility")
         {
            param1.triggerInvincibility(Number(propertyValues.duration) * 1000);
         }
         else if(propertyValues.reward == "Extra Time")
         {
            sceneManager.timeLimitCountdown += Number(propertyValues.duration);
         }
      }
   }
}

