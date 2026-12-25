package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.document.CollisionShape;
   import com.mockingbirdgames.document.Document;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.views.BehaviorView;
   import com.mockingbirdgames.views.InstanceView;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class ThrowBehavior extends GestureBehavior
   {
      
      private var nextBulletObject:int = 0;
      
      private var ticksSinceLastThrow:int = 0;
      
      public function ThrowBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.LOGIC,handleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.removeEventListener(LogicEvent.LOGIC,handleLogicTick);
      }
      
      override protected function handleSecondaryActionGesture() : void
      {
         var _loc1_:InstanceView = null;
         var _loc2_:Array = null;
         var _loc3_:SpriteResource = null;
         var _loc4_:BehaviorView = null;
         var _loc5_:BulletBehavior = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Point = null;
         var _loc9_:Matrix = null;
         var _loc10_:Point = null;
         var _loc11_:Number = NaN;
         var _loc12_:ObjectResource = null;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         if(ticksSinceLastThrow > Number(propertyValues.throwDelay))
         {
            ticksSinceLastThrow = 0;
            _loc1_ = new InstanceView(sceneManager);
            _loc1_.id = Document.getUniqueId();
            _loc2_ = getObjectPickerArrayResources("objects");
            if(_loc2_.length > 0)
            {
               if(nextBulletObject >= _loc2_.length)
               {
                  nextBulletObject = 0;
               }
               _loc12_ = _loc2_[nextBulletObject];
               _loc3_ = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(_loc12_.spriteResourceId);
            }
            if(_loc3_)
            {
               _loc1_.spriteView.spriteResource = _loc3_;
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,_loc3_.collisionShape ? _loc3_.collisionShape : CollisionShape.createRectangle(0,0,_loc3_.frameWidth,_loc3_.frameHeight));
               _loc13_ = _loc3_.frameWidth;
               _loc14_ = _loc3_.frameHeight;
               var _loc16_:int = int(nextBulletObject + 1);
               nextBulletObject = _loc16_;
            }
            else
            {
               _loc1_.spriteView.graphics.beginFill(16777215);
               _loc1_.spriteView.graphics.drawCircle(0,0,4);
               _loc1_.spriteView.graphics.endFill();
               _loc1_.physicsObject = sceneManager.physicsManager.createPhysicsObject(_loc1_.id,0,0,CollisionShape.createCircle(0,0,4));
               _loc13_ = 8;
               _loc14_ = 8;
            }
            _loc4_ = new BehaviorView(_loc1_,sceneManager);
            _loc5_ = new BulletBehavior(_loc1_,sceneManager);
            _loc4_.behavior = _loc5_;
            if(instanceView.facingDirection > 90)
            {
               _loc6_ = instanceView.rotation + instanceView.facingDirection + Number(propertyValues.angle);
            }
            else
            {
               _loc6_ = instanceView.rotation + instanceView.facingDirection - Number(propertyValues.angle);
            }
            _loc7_ = Number(propertyValues.projectileSpeed) * 1;
            _loc8_ = Point.polar(_loc7_,_loc6_ / 180 * Math.PI);
            _loc5_.velocityX = _loc8_.x;
            _loc5_.velocityY = _loc8_.y;
            _loc5_.gravityX = instanceView.physicsObject.gravityX;
            _loc5_.gravityY = instanceView.physicsObject.gravityY;
            if(_loc5_.gravityY == 0)
            {
               _loc5_.gravityY = 25;
            }
            _loc5_.shooter = instanceView;
            _loc1_.addBehaviorViewAt(_loc4_,0);
            _loc9_ = new Matrix();
            _loc9_.translate(Number(propertyValues.offsetX) * instanceView.spriteView.spriteResource.frameWidth,Number(propertyValues.offsetY) * instanceView.spriteView.spriteResource.frameHeight);
            _loc9_.rotate((instanceView.rotation + instanceView.facingDirection) / 180 * Math.PI);
            _loc10_ = _loc9_.transformPoint(new Point(0,0));
            if(instanceView.spriteView.scaleX < 0)
            {
               _loc10_.y *= -1;
            }
            _loc11_ = Number(propertyValues.bulletScale);
            if(!_loc11_ || isNaN(_loc11_))
            {
               _loc11_ = 1;
            }
            _loc1_.physicsObject.solid = false;
            _loc1_.x = instanceView.x + _loc10_.x;
            _loc1_.y = instanceView.y + _loc10_.y;
            _loc1_.rotation = instanceView.rotation;
            _loc1_.scaleX = instanceView.scaleX * _loc11_;
            _loc1_.scaleY = instanceView.scaleY * _loc11_;
            _loc1_.spriteView.scaleX = instanceView.spriteView.scaleX;
            _loc1_.depth = -Number.MAX_VALUE;
            _loc1_.layerId = instanceView.layerId;
            sceneManager.addInstanceView(_loc1_);
            playSound("sound",false);
            playAnimation();
         }
      }
      
      private function handleLogicTick(param1:LogicEvent) : void
      {
         var _loc3_:int = int(ticksSinceLastThrow + 1);
         ticksSinceLastThrow = _loc3_;
      }
   }
}

