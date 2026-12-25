package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class RandomCloakingBehavior extends LogicBehavior
   {
      
      private var cloaked:Boolean = false;
      
      private var variation:Number = 1;
      
      private var uncloakedSolid:Boolean;
      
      private var timeElapsed:Number = 0;
      
      private var uncloakedCollidable:Boolean;
      
      private var uncloakedVisible:Boolean;
      
      public function RandomCloakingBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         uncloakedVisible = param1.visible;
         uncloakedCollidable = param1.physicsObject.collidable;
         uncloakedSolid = param1.physicsObject.solid;
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:Number = Number(propertyValues.visibleDuration);
         var _loc3_:Number = Number(propertyValues.hiddenDuration);
         if(cloaked)
         {
            _loc4_ = _loc3_ * variation;
         }
         else
         {
            _loc4_ = _loc2_ * variation;
         }
         if(timeElapsed > _loc4_)
         {
            cloaked = !cloaked;
            variation = 1 + (Math.random() - 0.5) * Number(propertyValues.variation);
            timeElapsed = 0;
            if(cloaked)
            {
               uncloakedVisible = instanceView.visible;
               uncloakedCollidable = instanceView.physicsObject.collidable;
               uncloakedSolid = instanceView.physicsObject.solid;
               instanceView.visible = false;
               instanceView.physicsObject.collidable = false;
               instanceView.physicsObject.solid = false;
            }
            else
            {
               instanceView.visible = uncloakedVisible;
               instanceView.physicsObject.collidable = uncloakedCollidable;
               instanceView.physicsObject.solid = uncloakedSolid;
            }
         }
         else
         {
            timeElapsed += param1;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.visible = uncloakedVisible;
         instanceView.physicsObject.collidable = uncloakedCollidable;
         instanceView.physicsObject.solid = uncloakedSolid;
      }
   }
}

