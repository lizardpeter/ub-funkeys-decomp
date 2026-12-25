package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class RadarBehavior extends LogicBehavior
   {
      
      private var ticksSinceThink:int = 0;
      
      public function RadarBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      private function think() : void
      {
         var _loc5_:InstanceView = null;
         var _loc11_:Point = null;
         var _loc12_:Number = NaN;
         var _loc1_:Boolean = propertyValues.ignoreInvincible == "true";
         var _loc2_:Point = new Point(instanceView.x,instanceView.y);
         var _loc3_:InstanceView = null;
         var _loc4_:Number = Number.MAX_VALUE;
         for each(_loc5_ in sceneManager.instanceViews)
         {
            if(_loc5_ != instanceView)
            {
               if(_loc5_.playerFocus)
               {
                  if(!(_loc1_ && _loc5_.invincible))
                  {
                     _loc11_ = new Point(_loc5_.x,_loc5_.y);
                     _loc12_ = Point.distance(_loc11_,_loc2_);
                     if(_loc12_ < Number(propertyValues.range) && _loc12_ < _loc4_)
                     {
                        _loc3_ = _loc5_;
                        _loc4_ = _loc12_;
                     }
                  }
               }
            }
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc6_:Point = new Point(_loc3_.x,_loc3_.y);
         _loc6_ = _loc6_.subtract(_loc2_);
         var _loc7_:Number = Number(propertyValues.speed);
         if(_loc7_ >= 0 && _loc7_ < 10)
         {
            _loc7_ = 10;
         }
         else if(_loc7_ <= 0 && _loc7_ > -10)
         {
            _loc7_ = -10;
         }
         _loc6_.normalize(_loc7_);
         var _loc8_:Boolean = String(propertyValues.horizontal).toLowerCase() == "true";
         var _loc9_:Boolean = String(propertyValues.vertical).toLowerCase() == "true";
         instanceView.physicsObject.addForce(_loc8_ ? _loc6_.x : 0,_loc9_ ? _loc6_.y : 0);
         var _loc10_:Boolean = String(propertyValues.flip).toLowerCase() == "true";
         if(_loc10_)
         {
            if(_loc6_.x < 0)
            {
               instanceView.spriteView.scaleX = -1 * Math.abs(instanceView.spriteView.scaleX);
            }
            else if(_loc6_.x > 0)
            {
               instanceView.spriteView.scaleX = Math.abs(instanceView.spriteView.scaleX);
            }
         }
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc3_:int = int(ticksSinceThink + 1);
         ticksSinceThink = _loc3_;
         if(ticksSinceThink > Number(propertyValues.thinkDelay))
         {
            think();
            ticksSinceThink = 0;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.spriteView.scaleX = Math.abs(instanceView.spriteView.scaleX);
      }
   }
}

