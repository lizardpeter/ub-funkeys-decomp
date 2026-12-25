package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class CrushBehavior extends CollisionBehavior
   {
      
      public function CrushBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         if(param4 > 0 && param1.y - param1.physicsObject.collisionShapeHeight < param2.y + param2.physicsObject.collisionShapeHeight)
         {
            if(!param2.invincible)
            {
               --param2.health;
            }
         }
      }
   }
}

