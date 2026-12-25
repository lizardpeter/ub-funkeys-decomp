package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class BlowBehavior extends GestureBehavior
   {
      
      public function BlowBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleSecondaryActionGesture() : void
      {
         var _loc2_:InstanceView = null;
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc1_:Point = new Point(instanceView.x,instanceView.y);
         for each(_loc2_ in sceneManager.instanceViews)
         {
            _loc3_ = new Point(_loc2_.x,_loc2_.y);
            _loc4_ = _loc3_.subtract(_loc1_);
            _loc5_ = Math.atan2(_loc4_.y,_loc4_.x) / Math.PI * 180;
            if(Math.abs(_loc5_ - instanceView.rotation + instanceView.facingDirection) < Number(propertyValues.spread))
            {
               _loc6_ = Number(propertyValues.force);
               if(_loc6_ >= 0 && _loc6_ < 100)
               {
                  _loc6_ = 100;
               }
               else if(_loc6_ <= 0 && _loc6_ > -100)
               {
                  _loc6_ = -100;
               }
               _loc4_.normalize(_loc6_);
               _loc2_.physicsObject.addForce(_loc4_.x,_loc4_.y);
            }
         }
         playSound("sound");
         playAnimation("animation");
      }
   }
}

