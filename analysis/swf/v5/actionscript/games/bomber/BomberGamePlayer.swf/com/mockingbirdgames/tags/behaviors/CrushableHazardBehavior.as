package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CrushableHazardBehavior extends CollisionBehavior
   {
      
      public function CrushableHazardBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         super.handleCollision(param1,param2,param3,param4);
         if(!param2.playerFocus)
         {
            return;
         }
         if(param2.y < param1.y - param1.spriteView.height / 2)
         {
            if(!param1.invincible)
            {
               --param1.health;
            }
         }
         else if(!param2.invincible)
         {
            --param2.health;
         }
      }
   }
}

