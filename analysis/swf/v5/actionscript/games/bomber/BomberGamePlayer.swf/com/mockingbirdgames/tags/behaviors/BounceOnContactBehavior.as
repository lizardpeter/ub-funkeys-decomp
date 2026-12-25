package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class BounceOnContactBehavior extends CollisionBehavior
   {
      
      public function BounceOnContactBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override protected function handleCollision(param1:InstanceView, param2:InstanceView, param3:Number, param4:Number) : void
      {
         var _loc5_:Boolean = String(propertyValues.bouncePlayers).toLowerCase() == "true";
         var _loc6_:Boolean = String(propertyValues.bounceProps).toLowerCase() == "true";
         var _loc7_:Boolean = String(propertyValues.bounceSelf).toLowerCase() == "true";
         var _loc8_:Boolean = false;
         if(param2.isBullet)
         {
            return;
         }
         var _loc9_:Point = new Point(param1.physicsObject.x - param2.physicsObject.x,param1.physicsObject.y - param2.physicsObject.y);
         var _loc10_:Number = Number(propertyValues.amount) * 10;
         _loc9_.normalize(_loc10_);
         if(param2.playerFocus && _loc5_ || !param2.playerFocus && _loc6_)
         {
            param2.physicsObject.addForce(-_loc9_.x,-_loc9_.y);
            _loc8_ = true;
         }
         if(_loc7_ || _loc5_ && param1.playerFocus)
         {
            param1.physicsObject.addForce(_loc9_.x,_loc9_.y);
            _loc8_ = true;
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

