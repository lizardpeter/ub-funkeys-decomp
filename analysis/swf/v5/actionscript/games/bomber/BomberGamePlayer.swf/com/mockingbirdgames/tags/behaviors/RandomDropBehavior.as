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
   
   public class RandomDropBehavior extends LogicBehavior
   {
      
      private var nextBulletObject:int = 0;
      
      private var ticksSinceLastDrop:int = 0;
      
      public function RandomDropBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override protected function handleLogicTick(param1:Number) : void
      {
         var _loc5_:int = int(ticksSinceLastDrop - 1);
         ticksSinceLastDrop = _loc5_;
         var _loc2_:Number = Number(propertyValues.dropDelay);
         var _loc3_:Number = Math.random() * ticksSinceLastDrop;
         if(ticksSinceLastDrop <= 0 || _loc3_ < 1)
         {
            drop();
            ticksSinceLastDrop = _loc2_;
         }
      }
      
      private function drop() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:SpriteResource = null;
         var _loc8_:Number = NaN;
         var _loc9_:Point = null;
         var _loc10_:Number = NaN;
         var _loc11_:ObjectResource = null;
         var _loc1_:InstanceView = new InstanceView(sceneManager);
         _loc1_.id = Document.getUniqueId();
         var _loc4_:Array = getObjectPickerArrayResources("objects");
         if(_loc4_.length > 0)
         {
            if(nextBulletObject >= _loc4_.length)
            {
               nextBulletObject = 0;
            }
            _loc11_ = _loc4_[nextBulletObject];
            _loc5_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc11_.spriteResourceId);
         }
         if(_loc5_)
         {
            _loc1_.spriteView.spriteResource = _loc5_;
            _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,_loc5_.collisionShape ? _loc5_.collisionShape : CollisionShape.createRectangle(0,0,_loc5_.frameWidth,_loc5_.frameHeight));
            _loc2_ = _loc5_.frameWidth;
            _loc3_ = _loc5_.frameHeight;
            var _loc13_:int = int(nextBulletObject + 1);
            nextBulletObject = _loc13_;
         }
         else
         {
            _loc1_.spriteView.graphics.beginFill(16777215);
            _loc1_.spriteView.graphics.drawCircle(0,0,4);
            _loc1_.spriteView.graphics.endFill();
            _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,CollisionShape.createCircle(0,0,4));
            _loc2_ = 8;
            _loc3_ = 8;
         }
         var _loc6_:BehaviorView = new BehaviorView(_loc1_,sceneManager);
         var _loc7_:BulletBehavior = new BulletBehavior(_loc1_,sceneManager);
         _loc6_.behavior = _loc7_;
         _loc7_.velocityX = 0;
         _loc7_.velocityY = 0;
         _loc7_.gravityX = 0;
         _loc7_.gravityY = propertyValues.fallSpeed;
         _loc7_.shooter = instanceView;
         _loc1_.addBehaviorViewAt(_loc6_,0);
         _loc9_ = new Point(0,0);
         _loc10_ = Number(propertyValues.bulletScale);
         if(!_loc10_ || isNaN(_loc10_))
         {
            _loc10_ = 1;
         }
         _loc1_.physicsObject.solid = false;
         _loc1_.x = instanceView.x + _loc9_.x;
         _loc1_.y = instanceView.y + _loc9_.y;
         _loc1_.rotation = instanceView.rotation;
         _loc1_.scaleX = instanceView.scaleX * _loc10_;
         _loc1_.scaleY = instanceView.scaleY * _loc10_;
         _loc1_.spriteView.scaleX = instanceView.spriteView.scaleX;
         _loc1_.depth = -Number.MAX_VALUE;
         _loc1_.layerId = instanceView.layerId;
         sceneManager.addInstanceView(_loc1_);
         playSound("sound",false);
         playAnimation();
      }
   }
}

