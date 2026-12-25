package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.document.Document;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.BehaviorView;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Point;
   
   public class ShootAtPlayerBehavior extends LogicBehavior
   {
      
      private var ticksSinceLastShot:int = 0;
      
      private var nextBulletObject:int = 0;
      
      public function ShootAtPlayerBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      private function shootBulletAtPlayer() : void
      {
         var _loc1_:Point = null;
         var _loc2_:InstanceView = null;
         var _loc3_:Number = NaN;
         var _loc4_:InstanceView = null;
         var _loc5_:InstanceView = null;
         var _loc6_:Array = null;
         var _loc7_:SpriteResource = null;
         var _loc8_:BehaviorView = null;
         var _loc9_:BulletBehavior = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc12_:Number = NaN;
         var _loc13_:Point = null;
         var _loc14_:Number = NaN;
         var _loc15_:ObjectResource = null;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         if(ticksSinceLastShot > Number(propertyValues.shootDelay))
         {
            ticksSinceLastShot = 0;
            _loc1_ = new Point(instanceView.x,instanceView.y);
            _loc2_ = null;
            _loc3_ = Number.MAX_VALUE;
            for each(_loc4_ in sceneManager.instanceViews)
            {
               if(_loc4_ != instanceView)
               {
                  if(_loc4_.playerFocus)
                  {
                     _loc13_ = new Point(_loc4_.x,_loc4_.y);
                     _loc14_ = Point.distance(_loc13_,_loc1_);
                     if(_loc14_ < Number(propertyValues.range) && _loc14_ < _loc3_)
                     {
                        _loc2_ = _loc4_;
                        _loc3_ = _loc14_;
                     }
                  }
               }
            }
            if(_loc2_ == null)
            {
               return;
            }
            _loc5_ = new InstanceView(sceneManager);
            _loc5_.id = Document.getUniqueId();
            _loc6_ = getObjectPickerArrayResources("objects");
            if(_loc6_.length > 0)
            {
               if(nextBulletObject >= _loc6_.length)
               {
                  nextBulletObject = 0;
               }
               _loc15_ = _loc6_[nextBulletObject];
               _loc7_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc15_.spriteResourceId);
            }
            if(_loc7_)
            {
               _loc5_.spriteView.spriteResource = _loc7_;
               _loc5_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc5_.id,0,0,_loc7_.collisionShape ? _loc7_.collisionShape : CollisionShape.createRectangle(0,0,_loc7_.frameWidth,_loc7_.frameHeight));
               _loc16_ = _loc7_.frameWidth;
               _loc17_ = _loc7_.frameHeight;
               var _loc19_:int = int(nextBulletObject + 1);
               nextBulletObject = _loc19_;
            }
            else
            {
               _loc5_.spriteView.graphics.beginFill(16777215);
               _loc5_.spriteView.graphics.drawCircle(0,0,4);
               _loc5_.spriteView.graphics.endFill();
               _loc5_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc5_.id,0,0,CollisionShape.createCircle(0,0,4));
               _loc16_ = 8;
               _loc17_ = 8;
            }
            _loc8_ = new BehaviorView(_loc5_,sceneManager);
            _loc9_ = new BulletBehavior(_loc5_,sceneManager);
            _loc8_.behavior = _loc9_;
            _loc5_.addBehaviorViewAt(_loc8_,0);
            _loc9_.shooter = instanceView;
            _loc10_ = new Point(_loc2_.x,_loc2_.y);
            _loc10_ = _loc10_.subtract(_loc1_);
            _loc10_.normalize(propertyValues.bulletSpeed);
            _loc9_.velocityX = _loc10_.x;
            _loc9_.velocityY = _loc10_.y;
            _loc11_ = new Point(0,0);
            _loc12_ = Number(propertyValues.bulletScale);
            if(!_loc12_ || isNaN(_loc12_))
            {
               _loc12_ = 1;
            }
            _loc5_.x = instanceView.x + _loc11_.x;
            _loc5_.y = instanceView.y + _loc11_.y;
            _loc5_.rotation = instanceView.rotation;
            _loc5_.scaleX = instanceView.scaleX * _loc12_;
            _loc5_.scaleY = instanceView.scaleY * _loc12_;
            _loc5_.spriteView.scaleX = instanceView.spriteView.scaleX;
            _loc5_.depth = -Number.MAX_VALUE;
            _loc5_.layerId = instanceView.layerId;
            _loc5_.rotation += Math.atan2(_loc10_.y,_loc10_.x) * 180 / Math.PI;
            sceneManager.addInstanceView(_loc5_);
            playSound("sound",false);
            playAnimation();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc3_:int = int(ticksSinceLastShot + 1);
         ticksSinceLastShot = _loc3_;
         shootBulletAtPlayer();
      }
   }
}

