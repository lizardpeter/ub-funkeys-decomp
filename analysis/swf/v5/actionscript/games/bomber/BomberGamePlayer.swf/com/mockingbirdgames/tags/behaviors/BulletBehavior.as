package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Rectangle;
   
   public class BulletBehavior extends CollisionBehavior
   {
      
      public var gravityY:Number = 0;
      
      public var shooter:InstanceView;
      
      public var gravityX:Number = 0;
      
      public var velocityX:Number;
      
      public var velocityY:Number;
      
      public function BulletBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
         param1.physicsObject.solid = false;
         param1.isBullet = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         if(param2.isRicochet)
         {
            if(Math.random() > 0.5)
            {
               velocityX *= -1;
            }
            else
            {
               velocityY *= -1;
            }
            if(param2.isRicochetHurtShooter)
            {
               shooter = null;
            }
            return;
         }
         if(param2 == shooter)
         {
            return;
         }
         if(param2.isBullet)
         {
            return;
         }
         if(!param2.invincible)
         {
            if(!shooter || param2.playerFocus != shooter.playerFocus)
            {
               --param2.health;
            }
         }
         if(!param2.physicsObject.solid)
         {
            return;
         }
         param1.selfDestruct(false);
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         velocityX += gravityX * param1.deltaTime;
         velocityY += gravityY * param1.deltaTime;
         instanceView.x += velocityX;
         instanceView.y += velocityY;
         var _loc2_:Rectangle = new Rectangle();
         _loc2_.x = instanceView.x - instanceView.spriteView.originX * Math.abs(instanceView.spriteView.scaleX);
         _loc2_.y = instanceView.y - instanceView.spriteView.originY * Math.abs(instanceView.spriteView.scaleY);
         _loc2_.width = instanceView.spriteView.spriteResource.frameWidth * Math.abs(instanceView.spriteView.scaleX);
         _loc2_.height = instanceView.spriteView.spriteResource.frameHeight * Math.abs(instanceView.spriteView.scaleY);
         if(!sceneManager.gameBbox.intersects(_loc2_))
         {
            instanceView.selfDestruct(false);
         }
         if(instanceView.x > sceneManager.sceneView.width || instanceView.x < 0 || instanceView.y > sceneManager.sceneView.height || instanceView.y < 0)
         {
            instanceView.selfDestruct(false);
         }
      }
   }
}

