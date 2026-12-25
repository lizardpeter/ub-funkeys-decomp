package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class RandomMovementBehavior extends LogicBehavior
   {
      
      private var numTicksSinceDirectionChange:int = 0;
      
      public function RandomMovementBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         numTicksSinceDirectionChange = Number(propertyValues.delay);
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Point = null;
         var _loc5_:int = int(numTicksSinceDirectionChange + 1);
         numTicksSinceDirectionChange = _loc5_;
         if(numTicksSinceDirectionChange > Number(propertyValues.delay))
         {
            numTicksSinceDirectionChange = 0;
            _loc2_ = Number(propertyValues.speed) * 10;
            _loc3_ = Point.polar(_loc2_,Math.random() * 2 * Math.PI);
            instanceView.physicsObject.addForce(_loc3_.x,_loc3_.y);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

