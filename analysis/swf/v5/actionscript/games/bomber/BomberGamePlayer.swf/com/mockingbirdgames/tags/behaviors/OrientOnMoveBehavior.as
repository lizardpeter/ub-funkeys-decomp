package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class OrientOnMoveBehavior extends LogicBehavior
   {
      
      public function OrientOnMoveBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handlePostLogicTick(param1:Number) : void
      {
         var _loc2_:Number = Math.atan2(instanceView.physicsObject.velocityY,instanceView.physicsObject.velocityX);
         instanceView.rotation = _loc2_ / Math.PI * 180;
      }
   }
}

