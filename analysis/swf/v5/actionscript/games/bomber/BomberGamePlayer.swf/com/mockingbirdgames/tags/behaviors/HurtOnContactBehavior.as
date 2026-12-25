package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class HurtOnContactBehavior extends CollisionBehavior
   {
      
      public function HurtOnContactBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         var _loc5_:Boolean = String(propertyValues.hurtPlayers).toLowerCase() == "true";
         var _loc6_:Boolean = String(propertyValues.hurtProps).toLowerCase() == "true";
         var _loc7_:Boolean = String(propertyValues.hurtSelf).toLowerCase() == "true";
         var _loc8_:Boolean = false;
         if(param2.playerFocus && _loc5_ || !param2.playerFocus && _loc6_)
         {
            if(!param2.invincible)
            {
               --param2.health;
               _loc8_ = true;
            }
         }
         if(_loc7_)
         {
            if(!param1.invincible)
            {
               --param1.health;
               _loc8_ = true;
            }
         }
         if(_loc8_)
         {
            playSound("sound");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

